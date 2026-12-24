<!-- include start from ipsec/x509-revocation.xml.i -->
<leafNode name="revocation">
  <properties>
    <help>Certificate revocation policy for the peer certificate</help>
    <completionHelp>
      <list>strict ifuri relaxed</list>
    </completionHelp>
    <valueHelp>
      <format>strict</format>
      <description>Fail when no valid revocation information is available</description>
    </valueHelp>
    <valueHelp>
      <format>ifuri</format>
      <description>Fail only when the certificate names a CRL or OCSP URI and it is not available</description>
    </valueHelp>
    <valueHelp>
      <format>relaxed</format>
      <description>Fail only when the certificate is known to be revoked</description>
    </valueHelp>
    <constraint>
      <regex>(strict|ifuri|relaxed)</regex>
    </constraint>
  </properties>
</leafNode>
<!-- include end -->
