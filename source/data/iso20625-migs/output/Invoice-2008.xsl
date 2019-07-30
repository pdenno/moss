<?xml version="1.0"?>
<xsl:stylesheet xmlns:moss="http://moss.nist.gov/mig/INVOIC" xmlns:moss1="http://moss.nist.gov/mig/INVOIC" version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:s="http://www.stylusstudio.com/xquery">
    <xsl:template match="/">
        <fo:root xmlns:fo="http://www.w3.org/1999/XSL/Format">
            <fo:layout-master-set>
                <fo:simple-page-master master-name="default-page" page-height="11in" page-width="8.5in" margin-left="0.6in" margin-right="0.6in">
                    <fo:region-body margin-top="0.79in" margin-bottom="0.79in"/>
                </fo:simple-page-master>
            </fo:layout-master-set>
            <fo:page-sequence master-reference="default-page">
                <fo:flow flow-name="xsl-region-body">
                    <fo:block>
                        <fo:block font-weight="bold">
                            <fo:block>
                                <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                    <fo:table-column/>
                                    <fo:table-column/>
                                    <fo:table-body>
                                        <fo:table-row>
                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                <fo:block>
                                                    <fo:block>
                                                        <fo:list-block provisional-distance-between-starts="30pt" provisional-label-separation="10pt">
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:variable name="bold1">
                                                                                    <xsl:call-template name="bold">
                                                                                        <xsl:with-param name="value" select="normal"/>
                                                                                    </xsl:call-template>
                                                                                </xsl:variable>
                                                                                <fo:block font-weight="{$bold1}">
                                                                                    <fo:block>
                                                                                        <fo:inline font-weight="normal" font-style="italic">
                                                                                            <xsl:text>Seller</xsl:text>
                                                                                        </fo:inline>
                                                                                        <xsl:text>:</xsl:text>
                                                                                    </fo:block>
                                                                                </fo:block>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromParty_NAD_C080/moss:ShipFromNameText"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromParty_NAD_C059/moss:ShipFromAddressStreetAndNumber"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromAddressCity"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromParty_NAD_C819/moss:ShipFromAddressState"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromAddressPostcode"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromAddressCountryCode"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromParty_NAD_C082/moss:ShipFromPartyId"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                        </fo:list-block>
                                                    </fo:block>
                                                </fo:block>
                                            </fo:table-cell>
                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                <fo:block>
                                                    <fo:block>
                                                        <fo:list-block provisional-distance-between-starts="30pt" provisional-label-separation="10pt">
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <fo:inline font-weight="normal" font-style="italic">
                                                                                    <xsl:text>Buyer</xsl:text>
                                                                                </fo:inline>
                                                                                <xsl:text>:</xsl:text>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:BuyerParty_SG/moss1:BuyerParty_NAD/moss1:BuyerParty_NAD_C080/moss1:BuyerNameText"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:BuyerParty_SG/moss1:BuyerParty_NAD/moss1:BuyerParty_NAD_C059/moss1:BuyerStreetAddress"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:BuyerParty_SG/moss1:BuyerParty_NAD/moss1:BuyerAddressCity"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:BuyerParty_SG/moss1:BuyerParty_NAD/moss1:BuyerParty_NAD_C819/moss1:BuyerAddressState"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:BuyerParty_SG/moss1:BuyerParty_NAD/moss1:BuyerAddressPostcode"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:BuyerParty_SG/moss1:BuyerParty_NAD/moss1:BuyerAddressCountryCode"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:BuyerParty_SG/moss1:BuyerParty_NAD/moss1:BuyerParty_NAD_C082/moss1:BuyerPartyId"/>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                            <fo:list-item>
                                                                <fo:list-item-label end-indent="label-end()">
                                                                    <fo:block>●</fo:block>
                                                                </fo:list-item-label>
                                                                <fo:list-item-body start-indent="body-start()">
                                                                    <fo:block>
                                                                        <fo:block/>
                                                                    </fo:block>
                                                                </fo:list-item-body>
                                                            </fo:list-item>
                                                        </fo:list-block>
                                                    </fo:block>
                                                </fo:block>
                                            </fo:table-cell>
                                        </fo:table-row>
                                    </fo:table-body>
                                </fo:table>
                            </fo:block>
                        </fo:block>
                    </fo:block>
                </fo:flow>
            </fo:page-sequence>
        </fo:root>
    </xsl:template>
</xsl:stylesheet>