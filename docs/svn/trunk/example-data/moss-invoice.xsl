<?xml version="1.0" encoding="ISO-8859-1"?>
<xsl:stylesheet version='1.0'
                xmlns:moss='http://moss.nist.gov/mig/INVOIC' 
                xmlns:xsl='http://www.w3.org/1999/XSL/Transform' 
                xmlns:fo='http://www.w3.org/1999/XSL/Format'>

<!-- Note: Despite appearances, this is NOT an XSL stylesheet!  

     This XML file is similar to an XSL stylesheet, however, in most places where XSLT might
     use an XPath expression, this file uses an EDIPath expression. The purpose of this document 
     is to define the mapping of MOSS properties to positions in an invoice document. 
     Since MOSS properties are associated with EDIPaths, and not XPaths, these are what must
     be used.
--> 


<xsl:template match="/">
<fo:root xmlns:xsl='http://www.w3.org/1999/XSL/Transform' >
 <fo:layout-master-set>
  <fo:simple-page-master master-name='main-page' 
                         page-height='11in' 
                         page-width='8.5in' 
                         margin-left='1cm' 
                         margin-right='1cm'>
     <fo:region-body margin-top='5.395in' margin-bottom='2.9in' />
     <!-- The above value for 'margin-top' is set specifically so that the top of the body table meets almost exactly with 
	  the bottom of the header table.  This should only be changed if the height of the header (the part of the table 
	  above the list of items) is changed. -JB -->
    <fo:region-before margin-top="0.3in" region-name="first-page-header" extent="7in"/> 
    <!-- It does not really matter what the value of 'extent' is as long as it is large enough to fit the entire header 
	 and smaller than the height of the page -JB -->
    <fo:region-after region-name="first-page-footer" extent="2.95in"/>
   </fo:simple-page-master>
  <fo:simple-page-master master-name='repeat-page' 
                         page-height='11in' 
                         page-width='8.5in' 
                         margin-left='1cm' 
                         margin-right='1cm'>
     <fo:region-body margin-top='1.13in' margin-bottom='0.3in' />
    <fo:region-before region-name="rest-page-header" extent="5in"/>
    <fo:region-after region-name="rest-page-footer" extent="0.405in"/>
   </fo:simple-page-master>

 <fo:page-sequence-master master-name="all-pages">
   <fo:repeatable-page-master-alternatives>
     <fo:conditional-page-master-reference master-reference="main-page" page-position="first" />
     <fo:conditional-page-master-reference master-reference="repeat-page" page-position="rest" />
    </fo:repeatable-page-master-alternatives>
 </fo:page-sequence-master>

 </fo:layout-master-set>

<!--
 POD ToDo: - separate fo:static-content 
           - have a region-before for the title.
           - use apply-templates for line item content.
-->

<!-- Notes:
     - Apparently, text-align on fo:inline has no effect in FOP (thus space-start='3.2in' etc.)
       text-align on fo:block works, but blocks are arranged vertically. Thus I have used
       space-start in some places where text-align would have been much nicer. 
-->

<fo:page-sequence master-reference='all-pages'>

<!-- FIRST PAGE HEADER -->
 <fo:static-content flow-name="first-page-header">
   <fo:block>
   <!-- Title of document (this way because I don't know what I'm doing.) -->
   <fo:block-container>
     <fo:block>
     <fo:table>
       <fo:table-column/>
       <fo:table-body>
	 <fo:table-row height="0.5in">
	   <fo:table-cell display-align="after">
	     <fo:block width='19.5cm'>
	       <fo:inline font-size='12pt' text-align='start'>AIAG MOSS Proof-of-Concept</fo:inline>
	       <fo:inline font-size='14pt' text-align='right' space-start='3.2in'>COMMERCIAL INVOICE</fo:inline>
	     </fo:block>
	   </fo:table-cell>
	 </fo:table-row>
       </fo:table-body>
     </fo:table>
     </fo:block>
   </fo:block-container>

   <!-- ================ THE TABLE (Top part) ============================================== -->

    <fo:table width='100%' 
              border-style='solid' 
              border-width='1pt' 
              font-size='9pt'>
     <fo:table-column column-width='50%'/>
     <fo:table-column column-width='50%'/>
     <fo:table-body>

       <!-- =========================================================================================== -->
       <!-- First Row: Column for Seller, Column for table of Six boxes on RHS ============ -->
       <fo:table-row height='2.4cm'> <!-- measured 2.3cm-->

        <!-- Seller -->
        <fo:table-cell border-style='solid' border-width='1pt' display-align='before'>
        <fo:block font-size='6pt' margin-top='.03in' margin-left='.05in'>
          Seller (name, address, tax reference)</fo:block>
         <fo:block margin-top='.10cm' margin-left='.2cm'>
           <!-- ShipFromNameText -->
           <fo:block>
	     <xsl:value-of select='INVOIC.SG2[NAD.3035=SF].NAD.C080.3036(230:40:1)'/>	     
	   </fo:block>
           <!-- ShipFromAddressStreetAndNumber -->
           <fo:block>
            <xsl:value-of select='INVOIC.SG2[NAD.3035=SF].NAD.C059.3042(230:50:1)'/>,	  
           </fo:block>
           <fo:block> 
           <!-- ShipFromAddressCity --><fo:inline>
             <xsl:value-of select='INVOIC.SG2[NAD.3035=SF].NAD.3164(230:60)'/> 	   
	   </fo:inline>, 
              <fo:inline>
              <!-- ShipFromAddressState -->
             <xsl:value-of select='INVOIC.SG2[NAD.3035=SF].NAD.C819.3229(230:70:1)'/>	    
	      </fo:inline>, <fo:inline>
              <!-- ShipFromAddressPostCode -->
	      <xsl:value-of select='INVOIC.SG2[NAD.3035=SF].NAD.3251(230:80)'/> 
	      </fo:inline>
           </fo:block>
	   <fo:block>
              <!-- ShipFromAddressCountry -->
              <fo:inline>
		<xsl:value-of select='INVOIC.SG2[NAD.3035=SF].NAD.3207(230:90)'/>	     
	      </fo:inline>
              <fo:inline space-start='2in'>
		<xsl:value-of select='INVOIC.SG2[NAD.3035=SF].NAD.C082.3039(230:20:1)'/>
              </fo:inline>
           </fo:block>
          </fo:block>
         </fo:table-cell>

           <!-- Table 6 boxes ... -->
          <fo:table-cell border-style='solid' border-width='1pt' display-align='before'>
            <fo:block>
              <fo:table border-style='none'> <!-- Troublesome -->
               <fo:table-column column-width='50%'/>
               <fo:table-column column-width='50%'/>
               <fo:table-body>

                <fo:table-row border-style='none'>
		  <!-- Invoice Number -->
                 <fo:table-cell height='.8cm' border-style='solid' border-width='1pt' 
                  border-top='0pt' border-left="0pt" display-align='before'>
                  <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
                   Invoice Number</fo:block>
                  <fo:block margin-left='.05in'>
		    <xsl:value-of select='INVOIC.BGM.C006.1004(20:20:1)'/>
                  </fo:block>
                 </fo:table-cell>

		  <!-- Blank cell in upper LH corner -->
                 <fo:table-cell height='.8cm' border-style='solid' border-width='1pt' 
                   border-top='0pt' border-right='0pt' display-align='before'>
		 <fo:block/> </fo:table-cell>
               </fo:table-row>

               <fo:table-row>
		  <!-- Invoice Date -->
                 <fo:table-cell height='.8cm' border-style='solid' border-width='1pt'
                   display-align='before' border-left="0pt">
                  <fo:block font-size='6pt' margin-top='.5mm' margin-left='.05in'>
                   Invoice date (yyyy-mm-dd)</fo:block>
                  <fo:block margin-left='.05in'>		
		   <xsl:value-of select='INVOIC.DTM.C507.2380(30:10:2)'/>
                  </fo:block>
                 </fo:table-cell>

        	  <!-- Seller's Reference -->
                  <fo:table-cell height='.8cm' border-style='solid' border-width='1pt' 
                    border-right='0pt' display-align='before'>
		   <fo:block font-size='6pt' margin-top='.5mm' margin-left='.05in'>
                    Seller's reference</fo:block>
		    <fo:block margin-left='.05in'><!-- SellerRefNumber--></fo:block>
                  </fo:table-cell>
               </fo:table-row>

                <fo:table-row border-style='none'>
		  <!-- Buyer's Reference -->
                 <fo:table-cell height='.8cm' border-style='solid' border-right='1pt' 
                  border-bottom='0pt' display-align='before' border-left="0pt">
                  <fo:block font-size='6pt' margin-top='.5mm' margin-left='.05in'>
                   Buyer's reference</fo:block>
                  <fo:block margin-left='.05in'>  <!-- ASNNumber -->
		   <xsl:value-of select='INVOIC.SG26.SG30[RFF.1153=SI].RFF.C506.1154(1400:10:2)'/>
                  </fo:block>
                 </fo:table-cell>

        	  <!-- Other Reference -->
                 <fo:table-cell height='.8cm' border-style='none' 
                    display-align='before'>
		  <fo:block font-size='6pt' margin-top='.5mm' margin-left='.05in'>
                   Other Reference</fo:block>
		    <fo:block margin-left='.05in'><!-- OtherRefNumber --></fo:block>
                 </fo:table-cell>
             </fo:table-row>
            </fo:table-body>
           </fo:table>  <!-- End table for 6 boxes -->
          </fo:block>
        </fo:table-cell>
     </fo:table-row>

<!-- Row 2 -->
    <fo:table-row height='2.3cm'> <!-- measured -->
       <!-- =========================================================================================== -->
       <!-- Second row of top-level table, A table of Consignee and Buyer                               -->

       <!-- Consignee -->
        <fo:table-cell border-style='solid' border-width='1pt' display-align='before'>
         <fo:block font-size='6pt' margin-top='.05in' margin-left='.1cm'>
          Consignee (name, address, tax reference)</fo:block>
         <fo:block margin-top='.10cm' margin-left='.2cm'>
           <!-- ShipToNameText -->
           <fo:block>
	     <xsl:value-of select='INVOIC.SG2[NAD.3035=ST].NAD.C080.3036(230:40:1)'/>
	   </fo:block>
           <!-- ShipToAddressStreetAndNumber -->
           <fo:block>
             <xsl:value-of select='INVOIC.SG2[NAD.3035=ST].NAD.C059.3042(230:50:1)'/>	     ,
           </fo:block>
           <fo:block> 
           <!-- ShipToAddressCity --><fo:inline>
             <xsl:value-of select='INVOIC.SG2[NAD.3035=ST].NAD.3164(230:60)'/>
	   </fo:inline>,
              <fo:inline>
              <!-- ShipToAddressState -->
              <xsl:value-of select='INVOIC.SG2[NAD.3035=ST].NAD.C819.3229(230:70:1)'/>
	      </fo:inline>, <fo:inline> 
              <!-- ShipToAddressPostCode -->
              <xsl:value-of select='INVOIC.SG2[NAD.3035=ST].NAD.3251(230:80)'/>
	      </fo:inline> 
           </fo:block>
	   <fo:block>
              <!-- ShipToAddressCountry -->
              <fo:inline>
		<xsl:value-of select='INVOIC.SG2[NAD.3035=ST].NAD.3207(230:90)'/>
	      </fo:inline>
              <fo:inline space-start='2in'>
                <xsl:value-of select='INVOIC.SG2[NAD.3035=ST].NAD.C082.3039(230:20:1)'/> 
              </fo:inline>
           </fo:block>
          </fo:block>
        </fo:table-cell>

        <!-- Buyer -->
         <fo:table-cell border-style='solid' border-width='1pt' display-align='before'>
          <fo:block font-size='6pt' margin-top='.05in' margin-left='.05in'>
           Buyer (name, address, tax reference)</fo:block>
         <fo:block margin-top='.10cm' margin-left='.2cm'>
           <!-- BuyerNameText -->
           <fo:block>
	     <xsl:value-of select='INVOIC.SG2[NAD.3035=BY].NAD.C080.3036(230:40:1)'/>
	   </fo:block>
           <!-- BuyerAddressStreetAndNumber -->
           <fo:block>
             <xsl:value-of select='INVOIC.SG2[NAD.3035=BY].NAD.C059.3042(230:50:1)'/>,
	     
           </fo:block>
           <fo:block> 
           <!-- BuyerAddressCity --><fo:inline>
             <xsl:value-of select='INVOIC.SG2[NAD.3035=BY].NAD.3164(230:60)'/>
	   </fo:inline>,
              <fo:inline>
              <!-- BuyerAddressState -->
              <xsl:value-of select='INVOIC.SG2[NAD.3035=BY].NAD.C819.3229(230:70:1)'/>
	      </fo:inline>, <fo:inline>
              <!-- BuyerAddressPostCode -->
              <xsl:value-of select='INVOIC.SG2[NAD.3035=BY].NAD.3251(230:80)'/> 
	      </fo:inline>
           </fo:block>
	   <fo:block>
              <!-- BuyerAddressCountry -->
              <fo:inline>
		<xsl:value-of select='INVOIC.SG2[NAD.3035=BY].NAD.3207(230:90)'/>
	      </fo:inline>
              <fo:inline space-start='2in'>
                 <xsl:value-of select='INVOIC.SG2[NAD.3035=BY].NAD.C082.3039(230:20:1)'/>
              </fo:inline>
           </fo:block>
          </fo:block>
        </fo:table-cell>
      </fo:table-row>

<!-- Row 3 -->
    <fo:table-row>
     <fo:table-cell> <!-- LHS Cell -->
      <fo:block>
       <!-- =========================================================================================== -->
       <!-- LHS Table -->
         <fo:table width='100%'>
          <fo:table-column column-width='50%'/>
          <fo:table-column column-width='50%'/>
          <fo:table-body>
            <!-- Freight forwarder -->
            <fo:table-row >  <!-- measured -->
             <fo:table-cell height='2.35cm' border-style='solid' border-width='1pt' 
	                    border-left='0pt' border-top='0pt' display-align='before' 
                            number-columns-spanned='2'>
               <fo:block font-size='6pt' margin-top='1mm' margin-left='.05in'>
                Freight Forwarder (name, address, tax reference)</fo:block>
             </fo:table-cell> 
             </fo:table-row>  <!-- End of freight forwarder box --> 

             <fo:table-row> 
               <!-- Empty row --> 
              <fo:table-cell border-style='solid' border-width='1pt' border-left='0pt'
                             display-align='after'
	                     height='.72cm' number-columns-spanned='2'> <!-- measured -->
               <fo:block></fo:block>
              </fo:table-cell>
             </fo:table-row> 

             <fo:table-row >  <!-- Transport mode / means -->
              <fo:table-cell height='.8cm' border-style='solid' border-width='1pt' 
	      border-left='0pt' display-align='before'>
               <fo:block font-size='6pt' margin-top='.5mm' margin-left='.1cm'>
                Transport mode and means</fo:block>
               <fo:block margin-left='.15cm'>
                 <fo:inline>
                 <!-- Main Carriage Mode of Transport Name -->
                 <xsl:value-of select='INVOIC.SG9.TDT.C001.8179(510:40:1)'/>
		 </fo:inline>
                 <fo:inline space-start='1cm'>
                 <!-- Main Carriage Carrier Name Text -->
                 <xsl:value-of select='INVOIC.SG9.TDT.C040.3128(510:50:4)'/>
		 </fo:inline>
               </fo:block>
              </fo:table-cell>

              <!-- Port of loading --> 
              <fo:table-cell height='.8cm' border-style='solid' border-width='1pt' display-align='before'>
               <fo:block font-size='6pt' margin-top='.5mm' margin-left='.1cm'>
                <fo:inline>Port of Loading</fo:inline>                
                <fo:inline space-start='1.5cm' text-align-last='end'>UN/LOCODE</fo:inline>
		</fo:block>
               <fo:block margin-left='.15cm'>
                  <!-- ForeignPortOfLoadingNameText -->
		  <xsl:value-of select='INVOIC.SG2[NAD.3035=CL,LOC.3227=5].NAD.C080.3036(230:40:1)'/>
               </fo:block>
              </fo:table-cell>
             </fo:table-row> 

             <!-- Port of discharge / Final Place of delivery --> 
             <fo:table-row display-align='after'>  
              <fo:table-cell height='.8cm' border-style='solid' border-width='1pt' 
	      display-align='before' border-left='0pt'>
               <fo:block font-size='6pt' margin-top='.5mm' margin-left='1mm'>
                <fo:inline>Port of Discharge</fo:inline>
                <fo:inline space-start='1.5cm'>UN/LOCODE</fo:inline>
               </fo:block>
               <fo:block margin-left='.15cm'>
                  <!-- PortOfDischargeNameText -->
	          <xsl:value-of select='INVOIC.SG2[NAD.3035=CL,LOC.3227=11].NAD.C080.3036(230:40:1)'/>
                  <fo:inline space-start='.5cm'>
                  <!-- PortOfDischargeLocationCodeTerm -->
                   <xsl:value-of select='INVOIC.SG2[NAD.3035=CL,LOC.3227=11].LOC.C517.3225(240:20:1)'/>
                  </fo:inline>
                </fo:block>
              </fo:table-cell>

              <fo:table-cell height='.8cm' border-style='solid' border-width='1pt' display-align='before'>
               <fo:block font-size='6pt' margin-top='.5mm' margin-left='.1cm'>
                <fo:inline>Final Place Of Delivery</fo:inline>
                <fo:inline space-start='1.2cm'>UN/LOCODE</fo:inline>
                </fo:block>
               <fo:block> <!-- FinalPlaceOfDelivery--></fo:block>
              </fo:table-cell>
             </fo:table-row> 

           </fo:table-body>
          </fo:table>
          </fo:block>
          </fo:table-cell> <!-- Cell containing LHS Table-->


            <!-- RHS Table  ================================================== -->
	    <!-- UCR, ETC -->
           <fo:table-cell display-align='before'>
	   <fo:block>
            <fo:table>
               <fo:table-column column-width='50%'/>
               <fo:table-column column-width='50%'/>
               <fo:table-body>
                <!-- UCR -->
                <fo:table-row>
                 <fo:table-cell height='.7cm' border-style='solid' border-width='1pt' 
                                border-right='0pt' border-top='0pt'
                                display-align='before' number-columns-spanned='2'>
                    <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
                    Unique Consignment Reference</fo:block>
                   <fo:block text-align='right'><!-- Something like a UCR? --></fo:block>
                </fo:table-cell>
               </fo:table-row>

                <fo:table-row>
                <!-- Country of Origin -->
                 <fo:table-cell height='.75cm' border-style='solid' border-width='1pt' 
                                display-align='before'>
                    <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
                     <fo:inline>Country of Origin</fo:inline>
                     <fo:inline text-align='right' space-start='1.8cm'>ISO Code</fo:inline>
                   </fo:block> 
		   <fo:block>
		    <fo:inline>.</fo:inline>
  		     <fo:inline  space-start='3.6cm'>
                       <!-- ShipFromAddressCountryCode -->
  		       <xsl:value-of select='INVOIC.SG2[NAD.3035=SF].NAD.3207(230:90)'/>
                     </fo:inline>
                   </fo:block>
                  </fo:table-cell>

                <!-- Country of Destination -->
                 <fo:table-cell height='.75cm' border-style='solid' border-width='1pt' 
                                display-align='before'>
                    <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
                     <fo:inline>Country of Destination</fo:inline>
                     <fo:inline text-align='right' space-start='1.4cm'>ISO Code</fo:inline>
                   </fo:block> 
		   <fo:block>
		    <fo:inline>.</fo:inline>
  		     <fo:inline  space-start='3.6cm'>
                       <!-- ShipToAddressCountryCode -->
  		       <xsl:value-of select='INVOIC.SG2[NAD.3035=ST].NAD.3207(230:90)'/>
                     </fo:inline>
                   </fo:block>
                  </fo:table-cell>

               </fo:table-row>

            <!-- =============================================-->
            <!-- Four fields, no borders  -->
            <fo:table-row>
             <!-- Terms of delivery -->
             <fo:table-cell height='1.6cm' border-style='solid' border-width='0pt' display-align='before'>
               <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
               Terms of delivery</fo:block>
               <fo:block margin-left='.05in'>
                <!-- Terms of Delivery -->
         	<xsl:value-of select='INVOIC.SG26.SG47.TOD.C100.4053(2000:30:1)'/>
               </fo:block>
             </fo:table-cell>

             <!-- Relevant location -->
             <fo:table-cell height='1.65cm' border-style='solid' border-width='0pt' display-align='before'> 
              <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
               Relevant Location</fo:block>
              <fo:block margin-left='.05in'> </fo:block>
             </fo:table-cell>
            </fo:table-row>

           <fo:table-row >
             <!-- Terms of payment -->
             <fo:table-cell height='1.6cm' border-style='solid' display-align='center'
               border-top='0pt' border-right='0pt'>
              <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
                Terms Of Payment
              </fo:block>
              <fo:block margin-left='.05in'>
                <!-- Terms of Payment -->
           	<xsl:value-of select='INVOIC.SG26.SG47.TOD.4215(2000:20)'/>
              </fo:block>
             </fo:table-cell>

             <!-- Transaction currency -->
             <fo:table-cell height='1.6cm' border-style='solid' border-width='0pt'
                border-bottom='1pt' display-align='center'>
	       <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
                Transaction currency</fo:block>
	       <fo:block margin-left='.05in'>
                <!-- Transaction currency -->
	<!--OLDJB	<xsl:variable name="len" select="directory/length"/>
		<xsl:variable name="wid" select="directory/width"/>
		<xsl:variable name="hgt" select="directory/height"/>
		<xsl:value-of select="$len * $wid * $hgt"/>		-->
           	<xsl:value-of select='INVOIC.SG50.MOA.C516.6345(2210:10:3)'/>
               </fo:block>
              </fo:table-cell>
           </fo:table-row>

              </fo:table-body>
             </fo:table>
            </fo:block>

       </fo:table-cell>
      </fo:table-row>

<!-- Row 4 -->
    <fo:table-row>
     <fo:table-cell number-columns-spanned='2'>
     <fo:block>
       <fo:table>
          <fo:table-column column-width='20%'/>
          <fo:table-column column-width='40%'/>
          <fo:table-column/>
          <fo:table-column/>
          <fo:table-column/>
        <fo:table-body>
	<fo:table-row height='2.75cm'>

          <fo:table-cell> <!-- shipping marks -->
              <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='0pt'>
               Shipping Marks; Transport Unit ID</fo:block>
  	      <fo:block></fo:block>
          </fo:table-cell>

          <fo:table-cell> <!-- No and kind of packages -->
              <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='0pt'>
               No. and Kind of Packages; Shipping Description of Goods</fo:block>
  	      <fo:block></fo:block>
          </fo:table-cell>

          <fo:table-cell> <!-- Commodity Code -->
              <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='0pt'>
               Commodity Code</fo:block>
  	      <fo:block></fo:block>
          </fo:table-cell>

          <fo:table-cell> <!-- Total Gross Wt (kg) -->
	  <fo:block>
           <fo:table>
             <fo:table-column/>
	    <fo:table-body>

             <fo:table-row  height='1.2cm'>
              <fo:table-cell>
                <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='0pt'>
                 Total Gross Weight (kg)</fo:block>
  	        <fo:block margin-left='5mm'>
                <!-- GoodsGrossWeight -->
		<xsl:value-of select='INVOIC.SG14.MEA[MEA.6313=AAD].C174.6314(670:30:2)'/>
                </fo:block>
              </fo:table-cell>
             </fo:table-row>

             <fo:table-row>
              <fo:table-cell>
                <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='0pt'>
                 Total Net Weight (kg)</fo:block>
  	        <fo:block></fo:block>
              </fo:table-cell>
             </fo:table-row>
            </fo:table-body>
           </fo:table>
          </fo:block>

          </fo:table-cell>

          <fo:table-cell> <!-- Total Cube (m3) -->
              <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='0pt'>
               Total Cube (m3)</fo:block>
	      <fo:block margin-left='5mm'>
               <!-- GoodsVolumeMeasurementValue -->
              </fo:block>
          </fo:table-cell>

         </fo:table-row>
	</fo:table-body>
        </fo:table>
       </fo:block>
     </fo:table-cell>
    </fo:table-row> <!-- Row 4 -->
     </fo:table-body>
    </fo:table>
   </fo:block>
 </fo:static-content>

<!--=============== Second Header - Appears on all additional pages ===================-->
  <fo:static-content flow-name="rest-page-header">
    <fo:block>
      <fo:block-container>
	<fo:block>
	  <fo:table>
	    <fo:table-column/>
	    <fo:table-body>
	      <fo:table-row height="0.5in">
		<fo:table-cell display-align="after">
		  <fo:block width='19.5cm'>
		    <fo:inline font-size='12pt' text-align='start'>AIAG MOSS Proof-of-Concept</fo:inline>
		    <fo:inline font-size='14pt' text-align='right' space-start='3.2in'>COMMERCIAL INVOICE</fo:inline>
		  </fo:block>
		</fo:table-cell>
	      </fo:table-row>
	    </fo:table-body>
	  </fo:table>
	</fo:block>
      </fo:block-container>
	<fo:table width='100%' 
		  border-style='solid' 
		  border-width='1pt' 
		  font-size='9pt'>
	  <fo:table-column column-width='100%'/>
	  <fo:table-body>
            <fo:table-row>
              <fo:table-cell height='.8cm' border-style='solid' border-width='1pt' 
			     border-top='0pt' display-align='before'>
                <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
                  Invoice Number</fo:block>
                <fo:block margin-left='.05in'>		  
                  <xsl:value-of select='INVOIC.BGM.C006.1004(20:20:1)'/>
                </fo:block>
              </fo:table-cell>
	    </fo:table-row>
	    <fo:table-row height="0.15in">
	      <fo:table-cell>
		<fo:block></fo:block>
	      </fo:table-cell>
	    </fo:table-row>
	    <!-- The labels for the item table when it overflows onto additional pages.
		 (NOTE: Changing anything here will NOT affect the labels on the first page.
 		       Any changes should be made here, as well as in the top of the body [Below]) -JB -->
	    <fo:table-row border-width='1pt'>
	      <fo:table-cell border-style='solid' border-width='1pt'>			     
		<fo:block>
		  <fo:table>
		    <fo:table-column column-width='15%' border-end-style="solid" border-end-color="black" border-end-width="1pt"/>
		    <fo:table-column column-width='35%'/>
		    <fo:table-column column-width='5%'/>
		    <fo:table-column column-width='15%' border-end-style="solid" border-end-color="black" border-end-width="1pt"/>
		    <fo:table-column border-end-style="solid" border-end-color="black" border-end-width="1pt" number-columns-repeated="2"/>
		    <fo:table-column/>
		    <fo:table-body>
		      <fo:table-row border-width='0pt'> <!-- measured -->
			
			<!-- Item / Packages -->
			<fo:table-cell border-style='none'> 
			  <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			    Item / Packages</fo:block>  
			</fo:table-cell>
			
			<!-- Item Description, Product Code, Transport Unit ID -->
			<fo:table-cell border-style='none'> 
			  <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			    Item Description, Product Code, Transport Unit ID</fo:block> 
			</fo:table-cell>
			
			<!-- Origin -->  
			<fo:table-cell border-style='none'> 
			  <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			    Origin</fo:block>
			</fo:table-cell>
			
			<!-- Commodity Code -->  
			<fo:table-cell border-style='none'>
			  <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			    Commodity Code</fo:block>
			</fo:table-cell>
			
			<!-- Quantity -->  
			<fo:table-cell border-style='none'> 
			  <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			    Quantity</fo:block>
			</fo:table-cell>
			
			<!-- Unit Price -->
			<fo:table-cell border-style='none'> 
			  <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			    Unit Price</fo:block>
			</fo:table-cell>
			
			<!-- Amount -->
			<fo:table-cell border-style='none'> 
			  <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			    Amount</fo:block>
			</fo:table-cell>
		      </fo:table-row>
		    </fo:table-body>
		  </fo:table>
		</fo:block>
	      </fo:table-cell>
	    </fo:table-row>
	  </fo:table-body>
	</fo:table>
    </fo:block>
  </fo:static-content>

<!-- ==============================FOOTERS================================== -->

<fo:static-content flow-name="first-page-footer">
  <fo:block>
    <!--======== Bottom part of invoice - Invoice Clauses, Totals, Signatures, etc. ====-->      
    <fo:table border="1pt solid black">
      <fo:table-column column-width='65%'/>
      <fo:table-column column-width='15%'/>
      <fo:table-column/>
      <fo:table-body>
	<fo:table-row height='3.7cm' border-width='1pt'> <!-- measured 6.5cm total -->
	  
	  <fo:table-cell number-columns-spanned='2'> <!-- Invoice Clauses -->
	    <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='1pt'>
	      Invoice clauses</fo:block>
  	    <fo:block> </fo:block>
	  </fo:table-cell>
	  
	  <fo:table-cell> <!-- Total Amount, etc -->
	    <fo:block>
	      
	      <fo:table>
		<fo:table-column/>
		<fo:table-body>
		  
		  <fo:table-row> <!-- Total Amount -->
		    <fo:table-cell height='.75cm' border-style='solid' border-width='1pt' border-right='0pt' border-top="0pt"> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='1pt'>
			Total Amount (Gross)</fo:block>
    		      <fo:block> </fo:block>
		    </fo:table-cell>
		  </fo:table-row>
		  
		  <fo:table-row> <!-- Discount -->
		    <fo:table-cell height='.75cm' border-style='solid' border-width='1pt' border-right='0pt'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='1pt'>
			Discount</fo:block>
    		      <fo:block> </fo:block>
		    </fo:table-cell>
		  </fo:table-row>
		  
		  <fo:table-row> <!-- Delivery Charges -->
		    <fo:table-cell height='.75cm' border-style='solid' border-width='1pt' border-right='0pt'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='1pt'>
			Delivery Charges</fo:block>
    		      <fo:block> </fo:block>
		    </fo:table-cell>
		  </fo:table-row>
		  
		  <fo:table-row> <!-- Tax -->
		    <fo:table-cell height='.75cm' border-style='solid' border-width='1pt' border-right='0pt'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='1pt'>
			Tax</fo:block>
    		      <fo:block> </fo:block>
		    </fo:table-cell>
		  </fo:table-row>
		  
		  <fo:table-row> <!-- Total Amount Due -->
		    <fo:table-cell height='.75cm' border-style='solid' border-width='1pt' border-right='0pt'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='1pt'>
			Total Amount Due</fo:block>
     		      <fo:block text-align='right' margin-right='1mm'>
			<xsl:value-of select='INVOIC.SG50.MOA.C516.5004(2210:10:2)'/> 
		      </fo:block>
		    </fo:table-cell>
		    </fo:table-row>
		</fo:table-body>
	      </fo:table>
	      
	    </fo:block>
	  </fo:table-cell>
	</fo:table-row> <!-- large area for invoice clauses -->
	
	<fo:table-row height='.6cm' border-width='1pt'>    <!-- empty (wasted) area -->
	  <fo:table-cell number-columns-spanned='3'><fo:block> </fo:block></fo:table-cell>
	</fo:table-row>
	
	<fo:table-row height='2cm' border-width='1pt'>    <!--mostly wasted area ('it is hereby') -->
	  <fo:table-cell><fo:block margin-left='.1cm' margin-right='.1cm' font-size='6pt' 
				   margin-top='1.65cm' display-align='after'>
	      It is hereby certified that this invoice shows the actual price of the goods described, 
		that no other invoice has been or will be issued, and that all particulars are true 
	      and correct. </fo:block></fo:table-cell>
	  
	  <fo:table-cell number-columns-spanned='2'><fo:block> <!-- Lower RHS signature boxes, etc. -->
	      
	      <fo:table>
		<fo:table-column/>
		<fo:table-body>
		  
		  <!-- Name of Signatory -->
		  <fo:table-row height='.7cm'> 
		    <fo:table-cell  border-style='solid' border-width='1pt' border-right='0pt'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			Name of Signatory</fo:block>
    		      <fo:block> </fo:block>
		    </fo:table-cell>
		  </fo:table-row>
		  
		  <!-- Place -->
		  <fo:table-row  height='.7cm'>
		    <fo:table-cell border-width='1pt' border-right='0pt' border-style='solid'> 
			<fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'> 
			  Place (+ISO Code) and Date of Issue (yyy-mm-dd)</fo:block>
    			<fo:block> </fo:block>
		    </fo:table-cell>
		  </fo:table-row>
		  
		  <!-- Signature -->
		  <fo:table-row  height='.7cm' border-style='solid' border-width='1pt' 
				 border-bottom='0pt' border-right='0pt'> 
		    <fo:table-cell> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in' border-width='1pt'>
			Signature</fo:block>
    		      <fo:block> </fo:block>
		    </fo:table-cell>
		  </fo:table-row>
		</fo:table-body>
	      </fo:table>	      
	  </fo:block></fo:table-cell>	  
	</fo:table-row>	
      </fo:table-body>
    </fo:table>
      <fo:table border="1pt solid black">
	<fo:table-column/>
	<fo:table-body>
	  <fo:table-row>
	    <fo:table-cell>
	      <fo:block font-size="8pt" margin-left="0.05in">
		Page <fo:page-number/> of <fo:page-number-citation ref-id="endofdoc"/> 
	      </fo:block>
	    </fo:table-cell>
	  </fo:table-row>
	</fo:table-body>
      </fo:table>
  </fo:block>
</fo:static-content>


<fo:static-content flow-name="rest-page-footer">
  <fo:block>
    <fo:table border="1pt solid black">
      <fo:table-column/>
      <fo:table-body>
	<fo:table-row>
	  <fo:table-cell>
	    <fo:block font-size="8pt" margin-left="0.05in">
	      Page <fo:page-number/> of <fo:page-number-citation ref-id="endofdoc"/> 
	    </fo:block>
	  </fo:table-cell>
	</fo:table-row>
      </fo:table-body>
    </fo:table>
  </fo:block>
</fo:static-content>

<!--============================================End of Footers======================================================= -->

<!--=================== Body (Appears below header on Page 1 and overflows onto additional pages) =================== -->
<fo:flow flow-name='xsl-region-body'>
  <fo:block>
    <fo:table width='100%' 
              border-style='solid' 
              border-width='1pt' 
              font-size='9pt'>
      <fo:table-column column-width='50%'/>
      <fo:table-column column-width='50%'/>
      <fo:table-body>
	
	<!-- Beginning of item list 
	     (NOTE: Changes made to the table labels here likely need to be made to the labels in the additional page header [See Above]) -JB -->
	<fo:table-row border-width='1pt'>
	  <fo:table-cell border-style='solid' border-width='1pt' number-columns-spanned='2' 
			 height='6cm'> 
	    <fo:block>
	      <fo:table>
		<fo:table-column column-width='15%' border-end-style="solid" border-end-color="black" border-end-width="1pt"/>
		<fo:table-column column-width='35%'/>
		<fo:table-column column-width='5%'/>
		<fo:table-column column-width='15%' border-end-style="solid" border-end-color="black" border-end-width="1pt"/>
		<fo:table-column border-end-style="solid" border-end-color="black" border-end-width="1pt" number-columns-repeated="2"/>
		<fo:table-column/>
		<fo:table-body>
		  <fo:table-row border-width='0pt'> <!-- measured -->
		    
		    <!-- Item / Packages -->
		    <fo:table-cell border-style='none'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			Item / Packages</fo:block>  
		    </fo:table-cell>
		    
		    <!-- Item Description, Product Code, Transport Unit ID -->
		    <fo:table-cell border-style='none'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			Item Description, Product Code, Transport Unit ID</fo:block> 
		    </fo:table-cell>
		    
		    <!-- Origin -->  
		    <fo:table-cell border-style='none'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			Origin</fo:block>
		    </fo:table-cell>
		    
		    <!-- Commodity Code -->  
		    <fo:table-cell border-style='none'>
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			Commodity Code</fo:block>
		    </fo:table-cell>
		    
		    <!-- Quantity -->  
		    <fo:table-cell border-style='none'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
               Quantity</fo:block>
		      <fo:block id='item-quantity'/>
		    </fo:table-cell>
		    
		    <!-- Unit Price -->
		    <fo:table-cell border-style='none'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			Unit Price</fo:block>
		    </fo:table-cell>
		    
		    <!-- Amount -->
		    <fo:table-cell border-style='none'> 
		      <fo:block font-size='6pt' margin-top='.02in' margin-left='.05in'>
			Amount</fo:block>
		    </fo:table-cell>
		  </fo:table-row>
		  
		  <!-- ================================================================ -->
		  <!-- One row per line item -->
		  <!-- ================================================================ -->
		  
		  <xsl:for-each select='INVOIC.SG26(1090)'>
		    <fo:table-row border-style='none' height="0.4cm"> 
		      <!-- NOTE: Changing the height value above will affect the number of rows that fit on each page 
			   which is currently set specifically for rows of height 0.4cm -JB -->
		      
		      <!-- Item / Packages -->
		      <fo:table-cell border-style='none'> 
			<fo:block margin-left='1mm'>
			  <!-- Line Item Part Number -->
  			  <xsl:value-of select='INVOIC.SG26.LIN.C212.7140(1100:30:1)'/> /
			  <xsl:value-of select='INVOIC.SG14.PAC.7224(660:10)'/>	     
			</fo:block>
		      </fo:table-cell>
		      
		      <!-- Item Description, Product Code, Transport Unit ID -->
		      <fo:table-cell border-style='none'> 
			<fo:block margin-left='1mm'>
			  <!-- Line Item Description -->
  			  <xsl:value-of select='INVOIC.SG26.IMD.C273.7008(1130:30:4)'/>	  
			</fo:block>
		      </fo:table-cell>
		      
		      <!-- Origin -->  
		      <fo:table-cell border-style='none'> 
			<fo:block margin-left='1mm'>
			  <!-- Line Item Goods Country of Origin -->
  			  <xsl:value-of select='INVOIC.SG26.ALI.3239(1170:10)'/>	    
			</fo:block>
		      </fo:table-cell>
		      
		      <!-- Commodity Code -->  
		      <fo:table-cell border-style='none'>
			<fo:block margin-left='1mm'>
			  <!-- Line Item HTS Number -->
  			  <xsl:value-of select='INVOIC.SG26.PIA[PIA.7143=HS].C212.7140(1110:20:1)'/>
			</fo:block>
		      </fo:table-cell>
		      
		      <!-- Quantity -->  
		      <fo:table-cell border-style='none'> 
			<fo:block text-align='right' margin-right='1mm'>
			  <!-- Despatched Quantity -->
  			  <xsl:value-of select='INVOIC.SG26.QTY[QTY.6063=12].C186.6060(1150:10:2)'/>
			</fo:block>
		      </fo:table-cell>
		      
		      <!-- Unit Price -->  
		      <fo:table-cell border-style='none'> 
  			<fo:block text-align='right' margin-right='1mm'>
			  <!-- LineItemMonetaryUnitAmount -->
			  <xsl:value-of select='INVOIC.SG26.SG27.MOA[MOA.5025=146].C516.5004(1260:10:2)'/>
			</fo:block>
		      </fo:table-cell>
		      
		      <!-- Amount -->
		      <fo:table-cell border-style='none'> 
  			<fo:block text-align='right' margin-right='1mm'>
			  <xsl:value-of select='INVOIC.SG26.SG27.MOA[MOA.5025=203].C516.5004(1260:10:2)'/> 
			</fo:block>
		      </fo:table-cell>
		    </fo:table-row>
		  </xsl:for-each> 
		  
		</fo:table-body>
	      </fo:table>
	    </fo:block>
	  </fo:table-cell>
	</fo:table-row>		
	<!-- Close the main table -->
      </fo:table-body>
    </fo:table>
    <fo:block id="endofdoc"></fo:block>
  </fo:block>
</fo:flow>
<!-- ============================End of BODY================================ -->
</fo:page-sequence>
</fo:root>
</xsl:template>
</xsl:stylesheet>
