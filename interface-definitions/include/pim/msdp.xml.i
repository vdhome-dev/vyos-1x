<!-- include start from pim/msdp.xml.i -->
<node name="msdp">
  <properties>
    <help>Multicast Source Discovery Protocol (MSDP)</help>
  </properties>
  <children>
    <leafNode name="originator-id">
      <properties>
        <help>RP address used in originated source-active messages</help>
        <valueHelp>
          <format>ipv4</format>
          <description>IPv4 address</description>
        </valueHelp>
        <constraint>
          <validator name="ipv4-address"/>
        </constraint>
      </properties>
    </leafNode>
    <tagNode name="peer">
      <properties>
        <help>MSDP peer</help>
        <valueHelp>
          <format>ipv4</format>
          <description>IPv4 address of the MSDP peer</description>
        </valueHelp>
        <constraint>
          <validator name="ipv4-address"/>
        </constraint>
      </properties>
      <children>
        <leafNode name="password">
          <properties>
            <help>TCP MD5 password of the session</help>
            <constraint>
              <regex>[[:ascii:]]{1,80}</regex>
            </constraint>
          </properties>
        </leafNode>
        <node name="sa-filter">
          <properties>
            <help>Filter source-active messages</help>
          </properties>
          <children>
            <leafNode name="export">
              <properties>
                <help>Access-list for messages sent to the peer</help>
                <valueHelp>
                  <format>u32</format>
                  <description>Access-list to apply (IPv4)</description>
                </valueHelp>
                <completionHelp>
                  <path>policy access-list</path>
                </completionHelp>
                <constraint>
                  <validator name="numeric" argument="--range 1-2699"/>
                </constraint>
              </properties>
            </leafNode>
            <leafNode name="import">
              <properties>
                <help>Access-list for messages received from the peer</help>
                <valueHelp>
                  <format>u32</format>
                  <description>Access-list to apply (IPv4)</description>
                </valueHelp>
                <completionHelp>
                  <path>policy access-list</path>
                </completionHelp>
                <constraint>
                  <validator name="numeric" argument="--range 1-2699"/>
                </constraint>
              </properties>
            </leafNode>
          </children>
        </node>
        #include <include/source-address-ipv4.xml.i>
      </children>
    </tagNode>
  </children>
</node>
<!-- include end -->
