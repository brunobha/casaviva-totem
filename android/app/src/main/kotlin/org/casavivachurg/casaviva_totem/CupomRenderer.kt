package org.casavivachurg.casaviva_totem

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Typeface
import com.google.zxing.BarcodeFormat
import com.google.zxing.EncodeHintType
import com.google.zxing.qrcode.QRCodeWriter

/**
 * Desenha o cupom inteiro (itens da ação `imprimir`) num Bitmap preto e
 * branco, em fonte monoespaçada: `largura` colunas ocupam [LARGURA_PX].
 * LARGURA_PX = 576 (papel 80mm a 203 dpi) - a confirmar com a Clover.
 */
object CupomRenderer {
    const val LARGURA_PX = 576
    private const val MARGEM_LINHA = 1.25f

    private sealed interface Bloco {
        val altura: Int
        fun desenhar(canvas: Canvas, y: Float)
    }

    private class LinhasTexto(
        val linhas: List<String>,
        val paint: Paint,
        val alinhamento: String,
    ) : Bloco {
        val alturaLinha = (paint.textSize * MARGEM_LINHA).toInt()
        override val altura = alturaLinha * linhas.size
        override fun desenhar(canvas: Canvas, y: Float) {
            linhas.forEachIndexed { i, linha ->
                val largura = paint.measureText(linha)
                val x = when (alinhamento) {
                    "centro" -> (LARGURA_PX - largura) / 2
                    "direita" -> LARGURA_PX - largura
                    else -> 0f
                }
                canvas.drawText(linha, x, y + i * alturaLinha + paint.textSize, paint)
            }
        }
    }

    private class Colunas(val esquerda: String, val direita: String, val paint: Paint) : Bloco {
        override val altura = (paint.textSize * MARGEM_LINHA).toInt()
        override fun desenhar(canvas: Canvas, y: Float) {
            val base = y + paint.textSize
            val largDir = paint.measureText(direita)
            var esq = esquerda
            while (esq.isNotEmpty() && paint.measureText("$esq ") + largDir > LARGURA_PX) {
                esq = esq.dropLast(1)
            }
            canvas.drawText(esq, 0f, base, paint)
            canvas.drawText(direita, LARGURA_PX - largDir, base, paint)
        }
    }

    private class Linha(override val altura: Int) : Bloco {
        override fun desenhar(canvas: Canvas, y: Float) {
            val paint = Paint().apply { color = Color.BLACK; strokeWidth = 2f }
            canvas.drawLine(0f, y + altura / 2f, LARGURA_PX.toFloat(), y + altura / 2f, paint)
        }
    }

    private class Espaco(override val altura: Int) : Bloco {
        override fun desenhar(canvas: Canvas, y: Float) {}
    }

    private class Qr(val imagem: Bitmap) : Bloco {
        override val altura = imagem.height + 16
        override fun desenhar(canvas: Canvas, y: Float) {
            canvas.drawBitmap(imagem, (LARGURA_PX - imagem.width) / 2f, y + 8, null)
        }
    }

    fun desenhar(cupom: Map<String, Any?>): Bitmap {
        val colunas = (cupom["largura"] as? Number)?.toInt()?.coerceAtLeast(16) ?: 48
        val base = paint(1f, false, colunas)
        val alturaLinha = (base.textSize * MARGEM_LINHA).toInt()
        val blocos = mutableListOf<Bloco>()

        @Suppress("UNCHECKED_CAST")
        val itens = cupom["itens"] as? List<Map<String, Any?>> ?: emptyList()
        for (item in itens) {
            val negrito = item["negrito"] == true
            when (item["tipo"]) {
                "texto" -> {
                    val escala = when (item["tamanho"]) {
                        "grande" -> 1.5f
                        "enorme" -> 2f
                        else -> 1f
                    }
                    val p = paint(escala, negrito, colunas)
                    val porLinha = (colunas / escala).toInt().coerceAtLeast(1)
                    val linhas = quebrar(item["texto"]?.toString() ?: "", porLinha)
                    blocos += LinhasTexto(linhas, p, item["alinhamento"] as? String ?: "esquerda")
                }
                "colunas" -> blocos += Colunas(
                    item["esquerda"]?.toString() ?: "",
                    item["direita"]?.toString() ?: "",
                    paint(1f, negrito, colunas),
                )
                "linha" -> blocos += Linha(alturaLinha)
                "espaco" -> blocos += Espaco(alturaLinha * ((item["linhas"] as? Number)?.toInt() ?: 1))
                "qrcode" -> {
                    val tamanho = (item["tamanho"] as? Number)?.toInt()?.coerceIn(80, LARGURA_PX) ?: 300
                    blocos += Qr(qrCode(item["valor"]?.toString() ?: "", tamanho))
                }
                // A impressora corta ao fim do trabalho; aqui só avança o papel.
                "corte" -> blocos += Espaco(alturaLinha * 3)
            }
        }

        val altura = blocos.sumOf { it.altura }.coerceAtLeast(1)
        val bitmap = Bitmap.createBitmap(LARGURA_PX, altura, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        canvas.drawColor(Color.WHITE)
        var y = 0f
        for (bloco in blocos) {
            bloco.desenhar(canvas, y)
            y += bloco.altura
        }
        return bitmap
    }

    /** Fonte mono cujo tamanho faz `colunas` caracteres caberem na largura. */
    private fun paint(escala: Float, negrito: Boolean, colunas: Int): Paint {
        val p = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.BLACK
            typeface = Typeface.create(Typeface.MONOSPACE, if (negrito) Typeface.BOLD else Typeface.NORMAL)
            textSize = 20f
        }
        val larguraCaractere = p.measureText("M")
        p.textSize = 20f * (LARGURA_PX / (larguraCaractere * colunas)) * escala
        return p
    }

    private fun quebrar(texto: String, porLinha: Int): List<String> {
        val linhas = mutableListOf<String>()
        for (paragrafo in texto.split('\n')) {
            var resto = paragrafo
            if (resto.isEmpty()) linhas += ""
            while (resto.isNotEmpty()) {
                if (resto.length <= porLinha) {
                    linhas += resto
                    break
                }
                val corte = resto.lastIndexOf(' ', porLinha).takeIf { it > 0 } ?: porLinha
                linhas += resto.substring(0, corte).trimEnd()
                resto = resto.substring(corte).trimStart()
            }
        }
        return linhas
    }

    private fun qrCode(valor: String, tamanho: Int): Bitmap {
        val matriz = QRCodeWriter().encode(
            valor.ifEmpty { " " },
            BarcodeFormat.QR_CODE,
            tamanho,
            tamanho,
            mapOf(EncodeHintType.MARGIN to 1, EncodeHintType.CHARACTER_SET to "UTF-8"),
        )
        val bmp = Bitmap.createBitmap(matriz.width, matriz.height, Bitmap.Config.ARGB_8888)
        for (x in 0 until matriz.width) {
            for (y in 0 until matriz.height) {
                bmp.setPixel(x, y, if (matriz[x, y]) Color.BLACK else Color.WHITE)
            }
        }
        return bmp
    }
}
