#import "@preview/cram-snap:0.2.2": theader

= XML-Parser

#table(
  theader[⚠️ In case of emergency, rotate page 90° ⚠️],
  rotate(-90deg, reflow: true)[```Python
    def xmltodict(xml: str) -> dict:
      import xml.etree.ElementTree as ET
        root = ET.fromstring(xml)
        ml = lambda text: " ".join(segment.strip() for segment in text.split("\n") if segment.strip() != "")
        def _xmltodict(element: ET.Element) -> dict:
            children = [_xmltodict(child) for child in element]
            content = {"#text": ml(element.text)} if element.text and len(children) == 0 else {"children": children}
            return {element.tag: {
                **{f"@{key}": value for key, value in element.attrib.items()},
                **content
              }}
        return _xmltodict(root)
    ```],
)
