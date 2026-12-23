# Odoo 19 Community con los módulos españoles de OCA (modelos de Hacienda, libro de IVA, informes).
# VeriFactu (l10n_es_edi_verifactu) ya viene en Odoo. No usar "latest": cambiaría de versión sin avisar.
FROM odoo:19.0

USER root
COPY requirements.txt /tmp/requirements.txt
RUN apt-get update \
 && apt-get upgrade -y \
 && rm -rf /var/lib/apt/lists/* \
 && pip3 install --no-cache-dir --break-system-packages -r /tmp/requirements.txt \
 && rm /tmp/requirements.txt
USER odoo
