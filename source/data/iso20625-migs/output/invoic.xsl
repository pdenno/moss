<?xml version="1.0"?>
<xsl:stylesheet xmlns:moss="http://moss.nist.gov/mig/INVOIC" version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:s="http://www.stylusstudio.com/xquery">
    <xsl:template match="/">
        <html>
            <head/>
            <body>
                <div style="text-align: none;">
                    <table align="none" style="border-style: outset;border-width: 2pt;width: 100%;background-repeat: repeat" cellspacing="1pt">
                        <tbody>
                            <tr>
                                <td style="border-style: inset;border-width: 2pt;;vertical-align: middle;background-repeat: repeat">
                                    <div style="text-align: none;">
                                        <ul style="list-style-type: disk">
                                            <li>
                                                <div style="text-align: none;">
                                                    <div style="text-align: none;">
                                                        <xsl:text>Seller</xsl:text>
                                                    </div>
                                                </div>
                                            </li>
                                            <li>
                                                <div style="text-align: none;">
                                                    <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromParty_NAD_C080/moss:ShipFromNameText"/>
                                                </div>
                                            </li>
                                            <li>
                                                <div style="text-align: none;">
                                                    <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromAddressCity"/>
                                                </div>
                                            </li>
                                            <li>
                                                <div style="text-align: none;">
                                                    <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromParty_NAD_C819/moss:ShipFromAddressState"/>
                                                </div>
                                            </li>
                                            <li>
                                                <div style="text-align: none;">
                                                    <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromAddressCountryCode"/>
                                                </div>
                                            </li>
                                            <li>
                                                <div style="text-align: none;"/>
                                            </li>
                                            <li>
                                                <div style="text-align: none;">
                                                    <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromParty_NAD_C082/moss:ShipFromPartyId"/>
                                                </div>
                                            </li>
                                        </ul>
                                    </div>
                                </td>
                                <td style="border-style: inset;border-width: 2pt;;vertical-align: middle;background-repeat: repeat">
                                    <div style="text-align: none;"/>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>