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
                        <fo:block>
                            <fo:block>
                                <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                    <fo:table-column/>
                                    <fo:table-body>
                                        <fo:table-row>
                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                <fo:block>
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
                                                                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:Message_BGM/moss1:Message_BGM_C006/moss1:MessageNumber"/>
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
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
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
                                                                                                                                <xsl:value-of select="/moss1:deljit/moss1:INVOIC/moss1:MessageDate_DTM/moss1:MessageDate_DTM_C507/moss1:MessageIssueDtm"/>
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
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                    </fo:table-body>
                                                                                </fo:table>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:table-cell>
                                                                </fo:table-row>
                                                            </fo:table-body>
                                                        </fo:table>
                                                        <fo:block/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipToParty_SG/moss:ShipToParty_NAD/moss:ShipToParty_NAD_C080/moss:ShipToConsigneeNameText"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipToParty_SG/moss:ShipToParty_NAD/moss:ShipToParty_NAD_C059/moss:ShipToAddressStreetAndNumber"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipToParty_SG/moss:ShipToParty_NAD/moss:ShipToAddressCity"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipToParty_SG/moss:ShipToParty_NAD/moss:ShipToAddressPostcode"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipToParty_SG/moss:ShipToParty_NAD/moss:ShipToAddressCountryCode"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipToParty_SG/moss:ShipToParty_NAD/moss:ShipToParty_NAD_C082/moss:ShipToPartyId"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:BuyerParty_SG/moss:BuyerParty_NAD/moss:BuyerParty_NAD_C080/moss:BuyerNameText"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:BuyerParty_SG/moss:BuyerParty_NAD/moss:BuyerParty_NAD_C059/moss:BuyerStreetAddress"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:BuyerParty_SG/moss:BuyerParty_NAD/moss:BuyerAddressCity"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:BuyerParty_SG/moss:BuyerParty_NAD/moss:BuyerParty_NAD_C819/moss:BuyerAddressState"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:BuyerParty_SG/moss:BuyerParty_NAD/moss:BuyerAddressPostcode"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:BuyerParty_SG/moss:BuyerParty_NAD/moss:BuyerAddressCountryCode"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:BuyerParty_SG/moss:BuyerParty_NAD/moss:BuyerParty_NAD_C082/moss:BuyerPartyId"/>
                                                                                                    </fo:block>
                                                                                                </fo:block>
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
                                                        <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                                            <fo:table-column/>
                                                            <fo:table-column/>
                                                            <fo:table-body>
                                                                <fo:table-row>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                                                                    <fo:table-column/>
                                                                                    <fo:table-column/>
                                                                                    <fo:table-body>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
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
                                                                                                                                <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipFromParty_SG/moss:ShipFromParty_NAD/moss:ShipFromAddressCountryCode"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:ShipToParty_SG/moss:ShipToParty_NAD/moss:ShipToAddressCountryCode"/>
                                                                                                    </fo:block>
                                                                                                </fo:block>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                    </fo:table-body>
                                                                                </fo:table>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:table-cell>
                                                                </fo:table-row>
                                                            </fo:table-body>
                                                        </fo:table>
                                                        <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                                            <fo:table-column/>
                                                            <fo:table-column/>
                                                            <fo:table-column/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:MainCarriageTransportDetails_SG/moss:MainCarriageTransportDetails_TDT/moss:MainCarriageTransportDetails_TDT_C220/moss:MainCarriageModeCode"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:MainCarriageTransportDetails_SG/moss:MainCarriageTransportDetails_TDT/moss:MainCarriageTransportDetails_TDT_C001/moss:MainCarriageModeOfTransportName"/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:MainCarriageTransportDetails_SG/moss:MainCarriageTransportDetails_TDT/moss:MainCarriageTransportDetails_TDT_C040/moss:MainCarriageCarrierNameText"/>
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
                                                                                                <fo:block/>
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
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                                                                    <fo:table-column/>
                                                                                    <fo:table-body>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block>
                                                                                                    <fo:block>
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:PortOfLoading_SG/moss:PortOfLoading_NAD/moss:PortOfLoading_NAD_C080/moss:ForeignPortOfLoadingNameText"/>
                                                                                                    </fo:block>
                                                                                                </fo:block>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block>
                                                                                                    <fo:block>
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:GrossWeight_SG/moss:GrossWeight_MEA/moss:GrossWeight_MEA_C174/moss:GoodsGrossWeightUom"/>
                                                                                                    </fo:block>
                                                                                                </fo:block>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                    </fo:table-body>
                                                                                </fo:table>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                </fo:table-row>
                                                            </fo:table-body>
                                                        </fo:table>
                                                        <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                                            <fo:table-column/>
                                                            <fo:table-column/>
                                                            <fo:table-column/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:PortOfDischarge_SG/moss:PortOfDischarge_LOC/moss:PortOfDischarge_LOC_C517/moss:PortOfDischargeLocationCodeTerm"/>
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
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                </fo:table-row>
                                                            </fo:table-body>
                                                        </fo:table>
                                                        <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                                            <fo:table-column/>
                                                            <fo:table-column/>
                                                            <fo:table-column/>
                                                            <fo:table-column/>
                                                            <fo:table-column/>
                                                            <fo:table-body>
                                                                <fo:table-row>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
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
                                                                                                        <xsl:value-of select="/moss:deljit/moss:INVOIC/moss:GrossWeight_SG/moss:HandlingQuantity_MEA"/>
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
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                </fo:table-row>
                                                            </fo:table-body>
                                                        </fo:table>
                                                        <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                                            <fo:table-column/>
                                                            <fo:table-column/>
                                                            <fo:table-body>
                                                                <fo:table-row>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block/>
                                                                    </fo:table-cell>
                                                                    <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                        <fo:block>
                                                                            <fo:block>
                                                                                <fo:table width="100%" border-style="outset" border-width="2pt" background-repeat="repeat">
                                                                                    <fo:table-column/>
                                                                                    <fo:table-column/>
                                                                                    <fo:table-body>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                        <fo:table-row>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                            <fo:table-cell border-style="inset" border-width="2pt" background-repeat="repeat" display-align="center">
                                                                                                <fo:block/>
                                                                                            </fo:table-cell>
                                                                                        </fo:table-row>
                                                                                    </fo:table-body>
                                                                                </fo:table>
                                                                            </fo:block>
                                                                        </fo:block>
                                                                    </fo:table-cell>
                                                                </fo:table-row>
                                                            </fo:table-body>
                                                        </fo:table>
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