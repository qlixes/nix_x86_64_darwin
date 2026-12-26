{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.myProfiles.treesitter;

  # Referensi: nvim-treesitter/lua/nvim-treesitter/parsers.lua
  parserSpecs = {
    ada = { url = "https://github.com/briot/tree-sitter-ada"; rev = "b1d2035a83c43c0c66bf249ef8188ddfd12b9ca0"; };
    agda = { url = "https://github.com/tree-sitter/tree-sitter-agda"; rev = "e8d47a6987effe34d5595baf321d82d3519a8527"; };
    angular = { url = "https://github.com/dlvandenberg/tree-sitter-angular"; rev = "38a8014ed5452cd6b7cf1399c00177a1f5374256"; };
    apex = { url = "https://github.com/aheber/tree-sitter-sfapex"; rev = "06b8d2dc9258066df4139592c876bf5c37ce9fe5"; location = "apex"; };
    arduino = { url = "https://github.com/tree-sitter-grammars/tree-sitter-arduino"; rev = "11dd46c9ae25135c473c0003a133bb06a484af0c"; };
    asm = { url = "https://github.com/RubixDev/tree-sitter-asm"; rev = "839741fef4dab5128952334624905c82b40c7133"; };
    astro = { url = "https://github.com/virchau13/tree-sitter-astro"; rev = "213f6e6973d9b456c6e50e86f19f66877e7ef0ee"; };
    authzed = { url = "https://github.com/mleonidas/tree-sitter-authzed"; rev = "83e5c26a8687eb4688fe91d690c735cc3d21ad81"; };
    awk = { url = "https://github.com/Beaglefoot/tree-sitter-awk"; rev = "34bbdc7cce8e803096f47b625979e34c1be38127"; };
    bash = { url = "https://github.com/tree-sitter/tree-sitter-bash"; rev = "a06c2e4415e9bc0346c6b86d401879ffb44058f7"; hash="sha256-ONQ1Ljk3aRWjElSWD2crCFZraZoRj3b3/VELz1789GE="; };
    bass = { url = "https://github.com/vito/tree-sitter-bass"; rev = "28dc7059722be090d04cd751aed915b2fee2f89a"; };
    beancount = { url = "https://github.com/polarmutex/tree-sitter-beancount"; rev = "97e38a1f9a20ec3d34ea9381bb45f2ba988c0de0"; };
    bibtex = { url = "https://github.com/latex-lsp/tree-sitter-bibtex"; rev = "8d04ed27b3bc7929f14b7df9236797dab9f3fa66"; };
    bicep = { url = "https://github.com/tree-sitter-grammars/tree-sitter-bicep"; rev = "bff59884307c0ab009bd5e81afd9324b46a6c0f9"; };
    bitbake = { url = "https://github.com/tree-sitter-grammars/tree-sitter-bitbake"; rev = "9e1af186266318c15899a35cb4f44feb3e1215dc"; };
    blade = { url = "https://github.com/EmranMR/tree-sitter-blade"; rev = "b5291d1ba207a8ebb8383b2ecb8a8a6535210a50"; };
    bp = { url = "https://github.com/ambroisie/tree-sitter-bp"; rev = "v0.8.0"; };
    bpftrace = { url = "https://github.com/sgruszka/tree-sitter-bpftrace"; rev = "v0.6.2"; };
    brightscript = { url = "https://github.com/ajdelcimmuto/tree-sitter-brightscript"; rev = "0c534d56bb04778d0a3510bed5e720d1fe15cb76"; };
    c = { url = "https://github.com/tree-sitter-grammars/tree-sitter-c"; rev = "f3202ac4f1041e0b0a2b908147d5dd0e951da7b1"; };
    c3 = { url = "https://github.com/c3lang/tree-sitter-c3"; rev = "v13.0.1"; };
    c_sharp = { url = "https://github.com/tree-sitter/tree-sitter-c-sharp"; rev = "v0.25.0"; };
    caddy = { url = "https://github.com/opa-oz/tree-sitter-caddy"; rev = "2b0dd9066900568a3d6b33dc51d2e271cb48bd92"; };
    cairo = { url = "https://github.com/tree-sitter-grammars/tree-sitter-cairo"; rev = "6238f609bea233040fe927858156dee5515a0745"; };
    capnp = { url = "https://github.com/tree-sitter-grammars/tree-sitter-capnp"; rev = "7b0883c03e5edd34ef7bcf703194204299d7099f"; };
    chatito = { url = "https://github.com/tree-sitter-grammars/tree-sitter-chatito"; rev = "c0ed82c665b732395073f635c74c300f09530a7f"; };
    circom = { url = "https://github.com/Decurity/tree-sitter-circom"; rev = "2b08e767722ba5474f5ae1d10158f78956602e2a"; };
    clojure = { url = "https://github.com/clj-commons/tree-sitter-clojure"; rev = "56a4c9de7940d18bad086cce0815544e0ac2b7f6"; };
    cmake = { url = "https://github.com/uyha/tree-sitter-cmake"; rev = "v0.7.6"; };
    comment = { url = "https://github.com/tree-sitter-grammars/tree-sitter-comment"; rev = "8694b207ae3beffbb56b41d476396112551505f4"; };
    commonlisp = { url = "https://github.com/tree-sitter-grammars/tree-sitter-commonlisp"; rev = "32323509b3d9fe96607d151c2da2c9009eb13a2f"; };
    cooklang = { url = "https://github.com/addcninblue/tree-sitter-cooklang"; rev = "4ebe237c1cf64cf3826fc249e9ec0988fe07e58e"; };
    corn = { url = "https://github.com/corn-config/tree-sitter-corn"; rev = "464654742cbfd3a3de560aba120998f1d5dfa844"; };
    cpon = { url = "https://github.com/tree-sitter-grammars/tree-sitter-cpon"; rev = "594289eadfec719198e560f9d7fd243c4db678d5"; };
    cpp = { url = "https://github.com/tree-sitter/tree-sitter-cpp"; rev = "c009222808634c1014f82438d4883753516a2c24"; };
    css = { url = "https://github.com/tree-sitter/tree-sitter-css"; rev = "dda5cfc5722c429eaba1c910ca32c2c0c5bb1a3f"; };
    csv = { url = "https://github.com/tree-sitter-grammars/tree-sitter-csv"; rev = "f6bf6e35eb0b95fbadea4bb39cb9709507fcb181"; location = "csv"; };
    cuda = { url = "https://github.com/tree-sitter-grammars/tree-sitter-cuda"; rev = "v0.21.2"; };
    cue = { url = "https://github.com/cue-lang/tree-sitter-cue"; rev = "v0.2.0"; };
    d = { url = "https://github.com/gdamore/tree-sitter-d"; rev = "v0.9.1"; };
    dart = { url = "https://github.com/UserNobody14/tree-sitter-dart"; rev = "0038280b774b65c1b89ba7fec50624d8baed9fe1"; };
    desktop = { url = "https://github.com/ValdezFOmar/tree-sitter-desktop"; rev = "v1.1.1"; };
    devicetree = { url = "https://github.com/joelspadin/tree-sitter-devicetree"; rev = "e78bf56f206cb47bee28a217423acb651e076848"; };
    dhall = { url = "https://github.com/waves/tree-sitter-dhall"; rev = "62013259b26ac210d5de1abf64cf1b047ef88000"; };
    diff = { url = "https://github.com/tree-sitter-grammars/tree-sitter-diff"; rev = "ada384ac7bfc1307f32de474620120add29998fb"; };
    disassembly = { url = "https://github.com/ColinKennedy/tree-sitter-disassembly"; rev = "0229c0211dba909c5d45129ac784a3f4d49c243a"; };
    djot = { url = "https://github.com/treeman/tree-sitter-djot"; rev = "759a61896ccb2200a4becec4443e768638a21d58"; };
    dockerfile = { url = "https://github.com/camdencheek/tree-sitter-dockerfile"; rev = "971acdd908568b4531b0ba28a445bf0bb720aba5"; };
    dot = { url = "https://github.com/rydesun/tree-sitter-dot"; rev = "80327abbba6f47530edeb0df9f11bd5d5c93c14d"; generate = true; };
    doxygen = { url = "https://github.com/tree-sitter-grammars/tree-sitter-doxygen"; rev = "6069b1815b139080d6c562b5ff9ae2296cbc6602"; };
    dtd = { url = "https://github.com/tree-sitter-grammars/tree-sitter-xml"; rev = "5000ae8f22d11fbe93939b05c1e37cf21117162d"; location = "dtd"; };
    earthfile = { url = "https://github.com/glehmann/tree-sitter-earthfile"; rev = "19724a996d344665aac0a3901badb2e278796bf7"; };
    ebnf = { url = "https://github.com/RubixDev/ebnf"; rev = "8e635b0b723c620774dfb8abf382a7f531894b40"; location = "crates/tree-sitter-ebnf"; };
    editorconfig = { url = "https://github.com/ValdezFOmar/tree-sitter-editorconfig"; rev = "v2.0.0"; };
    eds = { url = "https://github.com/uyha/tree-sitter-eds"; rev = "26d529e6cfecde391a03c21d1474eb51e0285805"; };
    eex = { url = "https://github.com/connorlay/tree-sitter-eex"; rev = "f742f2fe327463335e8671a87c0b9b396905d1d1"; generate = true; };
    elixir = { url = "https://github.com/elixir-lang/tree-sitter-elixir"; rev = "8361af680e6a25bd0cf2467f9134e452592fe841"; };
    elm = { url = "https://github.com/elm-tooling/tree-sitter-elm"; rev = "e1e8fea161a1e66f3997855d316be2a43e4e956f"; };
    elsa = { url = "https://github.com/glapa-grossklag/tree-sitter-elsa"; rev = "0a66b2b3f3c1915e67ad2ef9f7dbd2a84820d9d7"; };
    elvish = { url = "https://github.com/elves/tree-sitter-elvish"; rev = "5e7210d945425b77f82cbaebc5af4dd3e1ad40f5"; };
    embedded_template = { url = "https://github.com/tree-sitter/tree-sitter-embedded-template"; rev = "3499d85f0a0d937c507a4a65368f2f63772786e1"; };
    enforce = { url = "https://github.com/simonvic/tree-sitter-enforce"; rev = "v0.4.1"; };
    erlang = { url = "https://github.com/WhatsApp/tree-sitter-erlang"; rev = "0.23.0"; };
    facility = { url = "https://github.com/FacilityApi/tree-sitter-facility"; rev = "e4bfd3e960de9f4b4648acb1c92e9b95b47d8cfb"; };
    faust = { url = "https://github.com/khiner/tree-sitter-faust"; rev = "v2.0.1"; };
    fennel = { url = "https://github.com/alexmozaidze/tree-sitter-fennel"; rev = "7221fb4f80dd74669e009c2094d6e03ab8c69836"; };
    fidl = { url = "https://github.com/google/tree-sitter-fidl"; rev = "bd81f6429a1539b05f52a4344bc9f6ac11d73d1f"; };
    firrtl = { url = "https://github.com/tree-sitter-grammars/tree-sitter-firrtl"; rev = "8503d3a0fe0f9e427863cb0055699ff2d29ae5f5"; };
    fish = { url = "https://github.com/ram02z/tree-sitter-fish"; rev = "b7f1d682941e0c62dfcd6bf9ef481638351bab16"; };
    foam = { url = "https://github.com/FoamScience/tree-sitter-foam"; rev = "f72e493dadcca6a334c113b4cbaf864460541de4"; };
    forth = { url = "https://github.com/AlexanderBrevig/tree-sitter-forth"; rev = "7190f2173060d19a2174c96bfb5b7c6f9745512b"; };
    fortran = { url = "https://github.com/stadelmanma/tree-sitter-fortran"; rev = "d05165a6f0bd044ba1f89865927a752dd5168e66"; };
    fsh = { url = "https://github.com/mgramigna/tree-sitter-fsh"; rev = "fad2e175099a45efbc98f000cc196d3674cc45e0"; };
    fsharp = { url = "https://github.com/ionide/tree-sitter-fsharp"; rev = "2e040feeae1044d9b763b592d83f829de5b4ec82"; location = "fsharp"; };
    func = { url = "https://github.com/tree-sitter-grammars/tree-sitter-func"; rev = "f780ca55e65e7d7360d0229331763e16c452fc98"; };
    gap = { url = "https://github.com/gap-system/tree-sitter-gap"; rev = "96fe2e49745ecd62b80cd19dca01fb52b83f93a1"; };
    gaptst = { url = "https://github.com/gap-system/tree-sitter-gaptst"; rev = "69086d7627c03e1f4baf766bcef14c60d9e92331"; };
    gdscript = { url = "https://github.com/PrestonKnopp/tree-sitter-gdscript"; rev = "9686853b696db07118ad110e440d6de0ca6498b4"; };
    gdshader = { url = "https://github.com/airblast-dev/tree-sitter-gdshader"; rev = "68268631c8b6dc093985f1246b099f81b30ea7d1"; };
    git_config = { url = "https://github.com/the-mikedavis/tree-sitter-git-config"; rev = "3a61756a81a86291a0f48e3eeeaa0692b9981aa9"; };
    git_rebase = { url = "https://github.com/the-mikedavis/tree-sitter-git-rebase"; rev = "32686d6b72980b36f876ae2d07719c9c3ed154e2"; };
    gitattributes = { url = "https://github.com/tree-sitter-grammars/tree-sitter-gitattributes"; rev = "8aa2846322d8d4f0711156418a51edcb149ff66a"; };
    gitcommit = { url = "https://github.com/gbprod/tree-sitter-gitcommit"; rev = "55a265cf763ec15d6e2d96bb206e3f5e30d82bae"; };
    gitignore = { url = "https://github.com/shunsambongi/tree-sitter-gitignore"; rev = "f4685bf11ac466dd278449bcfe5fd014e94aa504"; generate = true; };
    gleam = { url = "https://github.com/gleam-lang/tree-sitter-gleam"; rev = "fa6d0d94804f1b342e175865a3dbeb316ee5115e"; };
    glimmer = { url = "https://github.com/ember-tooling/tree-sitter-glimmer"; rev = "c67a73679db2945a686ca45d3e5318d86138e72a"; };
    glimmer_javascript = { url = "https://github.com/ember-tooling/tree-sitter-glimmer-javascript"; rev = "d9cf7a2f1dad3c6b660148eaf77e955d418fdb8b"; };
    glimmer_typescript = { url = "https://github.com/ember-tooling/tree-sitter-glimmer-typescript"; rev = "v0.3.1"; };
    glsl = { url = "https://github.com/tree-sitter-grammars/tree-sitter-glsl"; rev = "24a6c8ef698e4480fecf8340d771fbcb5de8fbb4"; };
    gn = { url = "https://github.com/tree-sitter-grammars/tree-sitter-gn"; rev = "bc06955bc1e3c9ff8e9b2b2a55b38b94da923c05"; };
    gnuplot = { url = "https://github.com/dpezto/tree-sitter-gnuplot"; rev = "v5.0.0"; };
    go = { url = "https://github.com/stefanvanburen/tree-sitter-go"; rev = "v0.25.2"; hash="sha256-+TKP6tfqBT+jvYt4Btbluu3btbkwYnT5WC3Q3sELF6A="; };
    goctl = { url = "https://github.com/chaozwn/tree-sitter-goctl"; rev = "49c43532689fe1f53e8b9e009d0521cab02c432b"; };
    godot_resource = { url = "https://github.com/PrestonKnopp/tree-sitter-godot-resource"; rev = "302c1895f54bf74d53a08572f7b26a6614209adc"; };
    gomod = { url = "https://github.com/camdencheek/tree-sitter-go-mod"; rev = "2e886870578eeba1927a2dc4bd2e2b3f598c5f9a"; };
    gosum = { url = "https://github.com/tree-sitter-grammars/tree-sitter-go-sum"; rev = "27816eb6b7315746ae9fcf711e4e1396dc1cf237"; };
    gotmpl = { url = "https://github.com/ngalaiko/tree-sitter-go-template"; rev = "06b2fd2ac32a7be71cdcf925eeeb868a68e2acde"; };
    gowork = { url = "https://github.com/omertuc/tree-sitter-go-work"; rev = "949a8a470559543857a62102c84700d291fc984c"; generate = true; };
    gpg = { url = "https://github.com/tree-sitter-grammars/tree-sitter-gpg-config"; rev = "4024eb268c59204280f8ac71ef146b8ff5e737f6"; };
    graphql = { url = "https://github.com/joowani/tree-sitter-graphql"; rev = "b1d368c339806d971818a4ca2099763a6c561f56"; };
    gren = { url = "https://github.com/gren-lang/tree-sitter-gren"; rev = "cecd8ce9b18f1803d37682f33b6224978fd04d31"; };
    groovy = { url = "https://github.com/murtaza64/tree-sitter-groovy"; rev = "2a6ddd558b6aa39c5b77d8db9fe9baf817486b2c"; };
    groq = { url = "https://github.com/ajrussellaudio/tree-sitter-groq"; rev = "1fa1ab0eb391a270957e8ad8c731b492e3645649"; };
    gstlaunch = { url = "https://github.com/tree-sitter-grammars/tree-sitter-gstlaunch"; rev = "549aef253fd38a53995cda1bf55c501174372bf7"; };
    hack = { url = "https://github.com/slackhq/tree-sitter-hack"; rev = "1a7ded90288189746c54861ac144ede97df95081"; generate = true; };
    hare = { url = "https://github.com/tree-sitter-grammars/tree-sitter-hare"; rev = "eed7ddf6a66b596906aa8ca3d40521b8278adc6f"; };
    haskell = { url = "https://github.com/tree-sitter-grammars/tree-sitter-haskell"; rev = "98aedbd2d6947a168ba3ba3755d70b0cb6b78395"; };
    haskell_persistent = { url = "https://github.com/MercuryTechnologies/tree-sitter-haskell-persistent"; rev = "577259b4068b2c281c9ebf94c109bd50a74d5857"; };
    hcl = { url = "https://github.com/tree-sitter-grammars/tree-sitter-hcl"; rev = "64ad62785d442eb4d45df3a1764962dafd5bc98b"; };
    heex = { url = "https://github.com/phoenixframework/tree-sitter-heex"; rev = "5842537f734d7c12685bf27d6005313e3e5a47a0"; };
    helm = { url = "https://github.com/ngalaiko/tree-sitter-go-template"; rev = "06b2fd2ac32a7be71cdcf925eeeb868a68e2acde"; location = "dialects/helm"; };
    hjson = { url = "https://github.com/winston0410/tree-sitter-hjson"; rev = "02fa3b79b3ff9a296066da6277adfc3f26cbc9e0"; generate = true; };
    hlsl = { url = "https://github.com/tree-sitter-grammars/tree-sitter-hlsl"; rev = "bab9111922d53d43668fabb61869bec51bbcb915"; };
    hocon = { url = "https://github.com/antosha417/tree-sitter-hocon"; rev = "c390f10519ae69fdb03b3e5764f5592fb6924bcc"; };
    hoon = { url = "https://github.com/urbit-pilled/tree-sitter-hoon"; rev = "1545137aadcc63660c47db9ad98d02fa602655d0"; };
    html = { url = "https://github.com/tree-sitter/tree-sitter-html"; rev = "73a3947324f6efddf9e17c0ea58d454843590cc0"; };
    htmldjango = { url = "https://github.com/interdependence/tree-sitter-htmldjango"; rev = "a10318892603d9a0b925df7cc7771a840304b997"; };
    http = { url = "https://github.com/rest-nvim/tree-sitter-http"; rev = "db8b4398de90b6d0b6c780aba96aaa2cd8e9202c"; };
    hurl = { url = "https://github.com/pfeiferj/tree-sitter-hurl"; rev = "v1.8.0"; };
    hyprlang = { url = "https://github.com/tree-sitter-grammars/tree-sitter-hyprlang"; rev = "cecd6b748107d9da1f7b4ca03ef95f1f71d93b8f"; };
    idl = { url = "https://github.com/cathaysia/tree-sitter-idl"; rev = "bba2a7b82ee5a6619463da9871adf4bdc7ff08c6"; };
    idris = { url = "https://github.com/kayhide/tree-sitter-idris"; rev = "v0.1.0"; };
    ini = { url = "https://github.com/justinmk/tree-sitter-ini"; rev = "e4018b5176132b4f3c5d6e61cea383f42288d0f5"; };
    inko = { url = "https://github.com/inko-lang/tree-sitter-inko"; rev = "v0.9.0"; };
    ispc = { url = "https://github.com/tree-sitter-grammars/tree-sitter-ispc"; rev = "ba1bb38ac8ddfa6aa7571cbfe9b4d029f7f77447"; };
    janet_simple = { url = "https://github.com/sogaiu/tree-sitter-janet-simple"; rev = "3c1bdcfff374138da03a1db25c75efce623910fe"; };
    java = { url = "https://github.com/tree-sitter/tree-sitter-java"; rev = "e10607b45ff745f5f876bfa3e94fbcc6b44bdc11"; };
    javadoc = { url = "https://github.com/rmuir/tree-sitter-javadoc"; rev = "13287f1ea408d1f3a7f88b7fcc72c2b4e64e3e0f"; };
    javascript = { url = "https://github.com/tree-sitter/tree-sitter-javascript"; rev = "58404d8cf191d69f2674a8fd507bd5776f46cb11"; };
    jinja = { url = "https://github.com/cathaysia/tree-sitter-jinja"; rev = "v0.13.1"; location = "tree-sitter-jinja"; };
    jinja_inline = { url = "https://github.com/cathaysia/tree-sitter-jinja"; rev = "v0.13.1"; location = "tree-sitter-jinja_inline"; };
    jjdescription = { url = "https://github.com/ribru17/tree-sitter-jjdescription"; rev = "v1.0.3"; };
    jq = { url = "https://github.com/flurie/tree-sitter-jq"; rev = "c204e36d2c3c6fce1f57950b12cabcc24e5cc4d9"; generate = true; };
    jsdoc = { url = "https://github.com/tree-sitter/tree-sitter-jsdoc"; rev = "658d18dcdddb75c760363faa4963427a7c6b52db"; };
    json = { url = "https://github.com/tree-sitter/tree-sitter-json"; rev = "254c42a6476413b776221e03982ac8ae159eeb72"; hash="sha256-gK4suNfS1Olq3pONPSH+Uyn820ru5TQqgl5q3wN/ADU="; };
    json5 = { url = "https://github.com/Joakker/tree-sitter-json5"; rev = "248b8564567087d7866be76569b182f6dd7e14e9"; };
    jsonnet = { url = "https://github.com/sourcegraph/tree-sitter-jsonnet"; rev = "ddd075f1939aed8147b7aa67f042eda3fce22790"; };
    julia = { url = "https://github.com/tree-sitter-grammars/tree-sitter-julia"; rev = "31529b006385d81b3860c342cfee39764d7d0be1"; generate = true; };
    just = { url = "https://github.com/casey/tree-sitter-just"; rev = "5685543a6e64f66335e25518c9ae8ffa1dae3d01"; };
    kcl = { url = "https://github.com/kcl-lang/tree-sitter-kcl"; rev = "v0.2.0"; };
    kconfig = { url = "https://github.com/tree-sitter-grammars/tree-sitter-kconfig"; rev = "9ac99fe4c0c27a35dc6f757cef534c646e944881"; };
    kdl = { url = "https://github.com/tree-sitter-grammars/tree-sitter-kdl"; rev = "v2.0.0"; };
    kitty = { url = "https://github.com/OXY2DEV/tree-sitter-kitty"; rev = "0e3eca6e786356bd37b1633f5e8b5a1c864333c1"; };
    kos = { url = "https://github.com/kos-lang/tree-sitter-kos"; rev = "a7338629da17c5246dc2129cd2a493a6ee59e922"; };
    kotlin = { url = "https://github.com/fwcd/tree-sitter-kotlin"; rev = "d6af96d2e23ef0a8ff5ab512864378cf08fba311"; };
    koto = { url = "https://github.com/koto-lang/tree-sitter-koto"; rev = "e8d41cbaca867aa1b0213e1fc1caeaf593da7bf7"; };
    kusto = { url = "https://github.com/Willem-J-an/tree-sitter-kusto"; rev = "8353a1296607d6ba33db7c7e312226e5fc83e8ce"; };
    lalrpop = { url = "https://github.com/traxys/tree-sitter-lalrpop"; rev = "27b0f7bb55b4cabd8f01a933d9ee6a49dbfc2192"; };
    latex = { url = "https://github.com/latex-lsp/tree-sitter-latex"; rev = "1d8222213289185a99ca1098c4cd67742e4d71e6"; generate = true; };
    lean = { url = "https://github.com/tree-sitter-grammars/tree-sitter-lean"; rev = "06f4927650edd3e0794fda28f659537fdfd3a2b5"; };
    ledger = { url = "https://github.com/cbarrete/tree-sitter-ledger"; rev = "d5f3973cfe2d42f98819336ce6334ada75b7696f"; };
    leo = { url = "https://github.com/r001/tree-sitter-leo"; rev = "6bc5564917edacd070afc4d33cf5e2e677831ea9"; };
    linkerscript = { url = "https://github.com/tree-sitter-grammars/tree-sitter-linkerscript"; rev = "f99011a3554213b654985a4b0a65b3b032ec4621"; };
    liquid = { url = "https://github.com/hankthetank27/tree-sitter-liquid"; rev = "e45dbac8c5fa95b1f0e00e7e0c04bc8855823391"; };
    liquidsoap = { url = "https://github.com/savonet/tree-sitter-liquidsoap"; rev = "v1.2.5"; };
    llvm = { url = "https://github.com/benwilliamgraham/tree-sitter-llvm"; rev = "2914786ae6774d4c4e25a230f4afe16aa68fe1c1"; };
    lua = { url = "https://github.com/tree-sitter-grammars/tree-sitter-lua"; rev = "10fe0054734eec83049514ea2e718b2a56acd0c9"; hash="sha256-VzaaN5pj7jMAb/u1fyyH6XmLI+yJpsTlkwpLReTlFNY="; };
    luadoc = { url = "https://github.com/tree-sitter-grammars/tree-sitter-luadoc"; rev = "4d04632a3a398b78af52e83be074883e722f40be"; };
    luap = { url = "https://github.com/tree-sitter-grammars/tree-sitter-luap"; rev = "c134aaec6acf4fa95fe4aa0dc9aba3eacdbbe55a"; };
    luau = { url = "https://github.com/tree-sitter-grammars/tree-sitter-luau"; rev = "a8914d6c1fc5131f8e1c13f769fa704c9f5eb02f"; };
    m68k = { url = "https://github.com/grahambates/tree-sitter-m68k"; rev = "ab9f2ad96db56619d05a6474a52e3dbdd705a637"; };
    make = { url = "https://github.com/tree-sitter-grammars/tree-sitter-make"; rev = "70613f3d812cbabbd7f38d104d60a409c4008b43"; };
    markdown = { url = "https://github.com/tree-sitter-grammars/tree-sitter-markdown"; rev = "41ff24a6c775492c543b09228aeb98d1cd2b3a0f"; location = "tree-sitter-markdown"; hash="sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c="; };
    markdown_inline = { url = "https://github.com/tree-sitter-grammars/tree-sitter-markdown"; rev = "41ff24a6c775492c543b09228aeb98d1cd2b3a0f"; location = "tree-sitter-markdown-inline"; hash="sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c="; };
    matlab = { url = "https://github.com/acristoffers/tree-sitter-matlab"; rev = "04fc94a9e317dc012e209b9370ec753e69c89834"; };
    menhir = { url = "https://github.com/tmcgilchrist/tree-sitter-menhir"; rev = "v0.6.1"; };
    mermaid = { url = "https://github.com/monaqa/tree-sitter-mermaid"; rev = "90ae195b31933ceb9d079abfa8a3ad0a36fee4cc"; };
    meson = { url = "https://github.com/tree-sitter-grammars/tree-sitter-meson"; rev = "3c4304db4aca0498c5c6e238b5e1c0050bd986da"; };
    mlir = { url = "https://github.com/artagnon/tree-sitter-mlir"; rev = "883387b78a17aa5c259753a4bcf78ad26ebe1fae"; generate = true; };
    nasm = { url = "https://github.com/naclsn/tree-sitter-nasm"; rev = "d1b3638d017f2a8585e26dcfc66fe1df94185e30"; };
    nginx = { url = "https://github.com/opa-oz/tree-sitter-nginx"; rev = "7cdf006ed1addef698fc680ae31721950f85e5e9"; };
    nickel = { url = "https://github.com/nickel-lang/tree-sitter-nickel"; rev = "993603d47173b0b6098f92a4d6a89505f719fec2"; };
    nim = { url = "https://github.com/alaviss/tree-sitter-nim"; rev = "ac72ba30d16edf0be021588a9301ede4accd6cf4"; };
    nim_format_string = { url = "https://github.com/aMOPel/tree-sitter-nim-format-string"; rev = "d45f75022d147cda056e98bfba68222c9c8eca3a"; };
    ninja = { url = "https://github.com/alemuller/tree-sitter-ninja"; rev = "0a95cfdc0745b6ae82f60d3a339b37f19b7b9267"; generate = true; };
    nix = { url = "https://github.com/nix-community/tree-sitter-nix"; rev = "a122db16a4d7886c838f5ecc2183d38e35fdb921"; hash="sha256-qd/9fB/oNGaf1svwaH+2Q9OSEzgCNArCNRL2W26X418="; };
    nqc = { url = "https://github.com/tree-sitter-grammars/tree-sitter-nqc"; rev = "14e6da1627aaef21d2b2aa0c37d04269766dcc1d"; };
    nu = { url = "https://github.com/nushell/tree-sitter-nu"; rev = "99817023fe9be1c56d1723112b757a9aa6217f3c"; };
    objc = { url = "https://github.com/tree-sitter-grammars/tree-sitter-objc"; rev = "181a81b8f23a2d593e7ab4259981f50122909fda"; };
    objdump = { url = "https://github.com/ColinKennedy/tree-sitter-objdump"; rev = "28d3b2e25a0b1881d1b47ed1924ca276c7003d45"; };
    ocaml = { url = "https://github.com/tree-sitter/tree-sitter-ocaml"; rev = "v0.26.0"; location = "grammars/ocaml"; };
    ocaml_interface = { url = "https://github.com/tree-sitter/tree-sitter-ocaml"; rev = "v0.26.0"; location = "grammars/interface"; };
    ocamllex = { url = "https://github.com/314eter/tree-sitter-ocamllex"; rev = "64d543e98b4092e2efe5d0c93d78ff4db9cbff39"; generate = true; };
    odin = { url = "https://github.com/tree-sitter-grammars/tree-sitter-odin"; rev = "d2ca8efb4487e156a60d5bd6db2598b872629403"; };
    pascal = { url = "https://github.com/Isopod/tree-sitter-pascal"; rev = "v0.10.3"; };
    passwd = { url = "https://github.com/ath3/tree-sitter-passwd"; rev = "20239395eacdc2e0923a7e5683ad3605aee7b716"; };
    pem = { url = "https://github.com/tree-sitter-grammars/tree-sitter-pem"; rev = "e525b177a229b1154fd81bc0691f943028d9e685"; };
    perl = { url = "https://github.com/tree-sitter-perl/tree-sitter-perl"; rev = "v2.1.4"; generate = true; };
    php = { url = "https://github.com/tree-sitter/tree-sitter-php"; rev = "v0.25.2"; location = "php"; hash="sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0="; };
    php_only = { url = "https://github.com/tree-sitter/tree-sitter-php"; rev = "v0.25.2"; location = "php_only"; };
    phpdoc = { url = "https://github.com/claytonrcarter/tree-sitter-phpdoc"; rev = "12d50307e6c02e5f4f876fa6cf2edea1f7808c0d"; };
    pioasm = { url = "https://github.com/leo60228/tree-sitter-pioasm"; rev = "afece58efdb30440bddd151ef1347fa8d6f744a9"; };
    pkl = { url = "https://github.com/apple/tree-sitter-pkl"; rev = "v0.22.0"; };
    po = { url = "https://github.com/tree-sitter-grammars/tree-sitter-po"; rev = "bd860a0f57f697162bf28e576674be9c1500db5e"; };
    pod = { url = "https://github.com/tree-sitter-perl/tree-sitter-pod"; rev = "554dfcab10cc5864053e2fc1e7893d8e8d3dc9b3"; generate = true; };
    poe_filter = { url = "https://github.com/tree-sitter-grammars/tree-sitter-poe-filter"; rev = "205a7d576984feb38a9fc2d8cfe729617f9e0548"; };
    pony = { url = "https://github.com/tree-sitter-grammars/tree-sitter-pony"; rev = "73ff874ae4c9e9b45462673cbc0a1e350e2522a7"; };
    powershell = { url = "https://github.com/airbus-cert/tree-sitter-powershell"; rev = "v0.26.6"; };
    printf = { url = "https://github.com/tree-sitter-grammars/tree-sitter-printf"; rev = "ec4e5674573d5554fccb87a887c97d4aec489da7"; };
    prisma = { url = "https://github.com/victorhqc/tree-sitter-prisma"; rev = "3556b2c1f20ec9ac91e92d32c43d9d2a0ca3cc49"; };
    promql = { url = "https://github.com/MichaHoffmann/tree-sitter-promql"; rev = "77625d78eebc3ffc44d114a07b2f348dff3061b0"; };
    properties = { url = "https://github.com/tree-sitter-grammars/tree-sitter-properties"; rev = "6310671b24d4e04b803577b1c675d765cbd5773b"; };
    proto = { url = "https://github.com/coder3101/tree-sitter-proto"; rev = "0.6.1"; };
    prql = { url = "https://github.com/PRQL/tree-sitter-prql"; rev = "09e158cd3650581c0af4c49c2e5b10c4834c8646"; };
    psv = { url = "https://github.com/tree-sitter-grammars/tree-sitter-csv"; rev = "f6bf6e35eb0b95fbadea4bb39cb9709507fcb181"; location = "psv"; };
    pug = { url = "https://github.com/zealot128/tree-sitter-pug"; rev = "27d9808b06cd63b3ec0f04aa4ea2e1932bd334aa"; };
    puppet = { url = "https://github.com/tree-sitter-grammars/tree-sitter-puppet"; rev = "15f192929b7d317f5914de2b4accd37b349182a6"; };
    purescript = { url = "https://github.com/postsolar/tree-sitter-purescript"; rev = "f541f95ffd6852fbbe88636317c613285bc105af"; };
    pymanifest = { url = "https://github.com/tree-sitter-grammars/tree-sitter-pymanifest"; rev = "debbdb83fe6356adc7261c41c69b45ba49c97294"; };
    python = { url = "https://github.com/tree-sitter/tree-sitter-python"; rev = "v0.25.0"; hash="sha256-F5XH21PjPpbwYylgKdwD3MZ5o0amDt4xf/e5UikPcxY="; };
    ql = { url = "https://github.com/tree-sitter/tree-sitter-ql"; rev = "d9d6c853caf0f882e6371e4d4da5817c48c8a8d8"; };
    qmldir = { url = "https://github.com/tree-sitter-grammars/tree-sitter-qmldir"; rev = "c57e00865a1a6f1cca83340d6dad91f13df55479"; };
    qmljs = { url = "https://github.com/yuja/tree-sitter-qmljs"; rev = "0.3.1"; };
    query = { url = "https://github.com/tree-sitter-grammars/tree-sitter-query"; rev = "8e9e223812ff30854fbc912adbec696ba5f0e023"; };
    r = { url = "https://github.com/r-lib/tree-sitter-r"; rev = "v1.3.0"; };
    racket = { url = "https://github.com/6cdh/tree-sitter-racket"; rev = "530640107e733f2fcac6ba63c505331d886b45d4"; };
    ralph = { url = "https://github.com/alephium/tree-sitter-ralph"; rev = "f6d81bf7a4599c77388035439cf5801cd461ff77"; };
    rasi = { url = "https://github.com/Fymyte/tree-sitter-rasi"; rev = "e735c6881d8b475aaa4ef8f0a2bdfd825b438143"; };
    razor = { url = "https://github.com/tris203/tree-sitter-razor"; rev = "d4664e409caaea12f73c9525484e3cf88b1cf718"; };
    rbs = { url = "https://github.com/joker1007/tree-sitter-rbs"; rev = "v0.2.3"; };
    re2c = { url = "https://github.com/tree-sitter-grammars/tree-sitter-re2c"; rev = "c18a3c2f4b6665e35b7e50d6048ea3cff770c572"; };
    readline = { url = "https://github.com/tree-sitter-grammars/tree-sitter-readline"; rev = "6b744c527aebd12e46a5ecb3aebdb8d621a8e83e"; };
    regex = { url = "https://github.com/tree-sitter/tree-sitter-regex"; rev = "b2ac15e27fce703d2f37a79ccd94a5c0cbe9720b"; };
    rego = { url = "https://github.com/FallenAngel97/tree-sitter-rego"; rev = "da2a1f63cd877efb05d56de61fe516e90012b9a7"; };
    requirements = { url = "https://github.com/tree-sitter-grammars/tree-sitter-requirements"; rev = "2c3bb291f497258ba417d052faa14a2dfee6d401"; };
    rescript = { url = "https://github.com/rescript-lang/tree-sitter-rescript"; rev = "d93f5cb4187bc233e8d76d2b19f4a2fe3084bce7"; };
    rifleconf = { url = "https://github.com/purarue/tree-sitter-rifleconf"; rev = "6389ef0fc0d48f0397ec233109c074a0cb685e36"; };
    rnoweb = { url = "https://github.com/bamonroe/tree-sitter-rnoweb"; rev = "1a74dc0ed731ad07db39f063e2c5a6fe528cae7f"; generate = true; };
    robot = { url = "https://github.com/Hubro/tree-sitter-robot"; rev = "85c0bf63b7146292404974e6b01d3f5cb2c80708"; };
    robots_txt = { url = "https://github.com/opa-oz/tree-sitter-robots-txt"; rev = "0c066107e3548de79316a6a4ec771e2f7cf7c468"; };
    roc = { url = "https://github.com/faldor20/tree-sitter-roc"; rev = "dbff3e8d78c7c2defd727188466fc91d4ee61ca8"; };
    ron = { url = "https://github.com/tree-sitter-grammars/tree-sitter-ron"; rev = "78938553b93075e638035f624973083451b29055"; };
    rst = { url = "https://github.com/stsewd/tree-sitter-rst"; rev = "a60f1070b824cb8bb8409b4b6d7da0d07997c30e"; };
    ruby = { url = "https://github.com/tree-sitter/tree-sitter-ruby"; rev = "ad907a69da0c8a4f7a943a7fe012712208da6dee"; };
    runescript = { url = "https://github.com/LostCityRS/tree-sitter-runescript"; rev = "cf85bbd5da0c5ad243301d889c7f84d790a4cae4"; };
    rust = { url = "https://github.com/tree-sitter/tree-sitter-rust"; rev = "77a3747266f4d621d0757825e6b11edcbf991ca5"; hash="sha256-Ls6tB6IxXDQDWwx0BJ7RgbheelC4MH8z97E7wwhkDcY="; };
    scala = { url = "https://github.com/tree-sitter/tree-sitter-scala"; rev = "v0.26.15"; };
    scfg = { url = "https://github.com/rockorager/tree-sitter-scfg"; rev = "d850fd470445d73de318a21d734d1e09e29b773c"; };
    scheme = { url = "https://github.com/6cdh/tree-sitter-scheme"; rev = "v0.25.0"; };
    scss = { url = "https://github.com/simeonoff/tree-sitter-scss"; rev = "db0072fc9af1a2b488b646b4e6360e96541f495d"; };
    sflog = { url = "https://github.com/aheber/tree-sitter-sfapex"; rev = "06b8d2dc9258066df4139592c876bf5c37ce9fe5"; location = "sflog"; };
    slang = { url = "https://github.com/tree-sitter-grammars/tree-sitter-slang"; rev = "1dbcc4abc7b3cdd663eb03d93031167d6ed19f56"; };
    slim = { url = "https://github.com/theoo/tree-sitter-slim"; rev = "d4ff7e388eb271c04662f2176c08548c9c51078f"; };
    slint = { url = "https://github.com/slint-ui/tree-sitter-slint"; rev = "68b25244cec6eb9d7f8f790ef781c29c822d8f84"; };
    smali = { url = "https://github.com/tree-sitter-grammars/tree-sitter-smali"; rev = "cdf4fd71a6e24cc1da5b1061420f2489fc9e8ff3"; };
    smithy = { url = "https://github.com/indoorvivants/tree-sitter-smithy"; rev = "ec4fe14586f2b0a1bc65d6db17f8d8acd8a90433"; };
    snakemake = { url = "https://github.com/osthomas/tree-sitter-snakemake"; rev = "68010430c3e51c0e84c1ce21c6551df0e2469f51"; };
    snl = { url = "https://github.com/minijackson/tree-sitter-snl"; rev = "846e2d6809ac5863a15b5494f20fd267c21221c8"; };
    solidity = { url = "https://github.com/JoranHonig/tree-sitter-solidity"; rev = "048fe686cb1fde267243739b8bdbec8fc3a55272"; };
    soql = { url = "https://github.com/aheber/tree-sitter-sfapex"; rev = "06b8d2dc9258066df4139592c876bf5c37ce9fe5"; location = "soql"; };
    sosl = { url = "https://github.com/aheber/tree-sitter-sfapex"; rev = "06b8d2dc9258066df4139592c876bf5c37ce9fe5"; location = "sosl"; };
    sourcepawn = { url = "https://github.com/nilshelmig/tree-sitter-sourcepawn"; rev = "2ef2d389c29b952f8b23909783f7d3c7972046f5"; };
    sparql = { url = "https://github.com/GordianDziwis/tree-sitter-sparql"; rev = "1ef52d35a73a2a5f2e433ecfd1c751c1360a923b"; };
    sproto = { url = "https://github.com/hanxi/tree-sitter-sproto"; rev = "d554c1456e35e7b2690552d52921c987d0cf6799"; };
    sql = { url = "https://github.com/derekstride/tree-sitter-sql"; rev = "df94628d6880d4850573bd8e632959b118c457de"; };
    squirrel = { url = "https://github.com/tree-sitter-grammars/tree-sitter-squirrel"; rev = "072c969749e66f000dba35a33c387650e203e96e"; };
    ssh_config = { url = "https://github.com/tree-sitter-grammars/tree-sitter-ssh-config"; rev = "0c35b243392268f48fd096607da192d76c843398"; };
    starlark = { url = "https://github.com/tree-sitter-grammars/tree-sitter-starlark"; rev = "5654e4512e83f3a3f7dfab3de80715c1e2eea4a4"; };
    strace = { url = "https://github.com/sigmaSd/tree-sitter-strace"; rev = "ac874ddfcc08d689fee1f4533789e06d88388f29"; };
    styled = { url = "https://github.com/mskelton/tree-sitter-styled"; rev = "319cdcaa0346ba6db668a222d938e5c3569e2a51"; };
    supercollider = { url = "https://github.com/madskjeldgaard/tree-sitter-supercollider"; rev = "2b03ff49dd19b046add072d0861c4d1ca8a384c8"; };
    superhtml = { url = "https://github.com/kristoff-it/superhtml"; rev = "v0.7.1"; location = "tree-sitter-superhtml"; };
    surface = { url = "https://github.com/connorlay/tree-sitter-surface"; rev = "f4586b35ac8548667a9aaa4eae44456c1f43d032"; generate = true; };
    svelte = { url = "https://github.com/tree-sitter-grammars/tree-sitter-svelte"; rev = "ae5199db47757f785e43a14b332118a5474de1a2"; };
    sway = { url = "https://github.com/FuelLabs/tree-sitter-sway.git"; rev = "9b7845ce06ecb38b040c3940970b4fd0adc331d1"; };
    swift = { url = "https://github.com/alex-pinkus/tree-sitter-swift"; rev = "722a65a4e1d504534a7dde2053cf6d98e746d9b3"; generate = true; };
    sxhkdrc = { url = "https://github.com/RaafatTurki/tree-sitter-sxhkdrc"; rev = "440d5f913d9465c9c776a1bd92334d32febcf065"; generate = true; };
    systemtap = { url = "https://github.com/ok-ryoko/tree-sitter-systemtap"; rev = "f2b378a9af0b7e1192cff67a5fb45508c927205d"; };
    systemverilog = { url = "https://github.com/gmlarumbe/tree-sitter-systemverilog"; rev = "b9b112a3035ad764ffae07b9b66fefd63e08fb3f"; };
    t32 = { url = "https://github.com/xasc/tree-sitter-t32"; rev = "v10.0.0"; };
    tablegen = { url = "https://github.com/tree-sitter-grammars/tree-sitter-tablegen"; rev = "b1170880c61355aaf38fc06f4af7d3c55abdabc4"; };
    tact = { url = "https://github.com/tact-lang/tree-sitter-tact"; rev = "1c689f0a8bbe5910db628a62bfc26d37f54bf9be"; };
    tcl = { url = "https://github.com/tree-sitter-grammars/tree-sitter-tcl"; rev = "90e87ed495a04fd0bf18db4be12b7033cd7402f6"; };
    teal = { url = "https://github.com/euclidianAce/tree-sitter-teal"; rev = "ac6b42ffb23d5d52b582c02508dd3524ac0ba3df"; generate = true; };
    templ = { url = "https://github.com/vrischmann/tree-sitter-templ"; rev = "14b3c846ca3a48df7c6f56be9b72bba3f855e86f"; };
    tera = { url = "https://github.com/uncenter/tree-sitter-tera"; rev = "v0.1.3"; };
    terraform = { url = "https://github.com/tree-sitter-grammars/tree-sitter-hcl"; rev = "64ad62785d442eb4d45df3a1764962dafd5bc98b"; location = "dialects/terraform"; };
    textproto = { url = "https://github.com/PorterAtGoogle/tree-sitter-textproto"; rev = "568471b80fd8793d37ed01865d8c2208a9fefd1b"; };
    thrift = { url = "https://github.com/tree-sitter-grammars/tree-sitter-thrift"; rev = "68fd0d80943a828d9e6f49c58a74be1e9ca142cf"; };
    tiger = { url = "https://github.com/ambroisie/tree-sitter-tiger"; rev = "4a77b2d7a004587646bddc4e854779044b6db459"; };
    tlaplus = { url = "https://github.com/tlaplus-community/tree-sitter-tlaplus"; rev = "add40814fda369f6efd989977b2c498aaddde984"; };
    todotxt = { url = "https://github.com/arnarg/tree-sitter-todotxt"; rev = "3937c5cd105ec4127448651a21aef45f52d19609"; generate = true; };
    toml = { url = "https://github.com/tree-sitter-grammars/tree-sitter-toml"; rev = "64b56832c2cffe41758f28e05c756a3a98d16f41"; hash="sha256-m9RlGkHiOL/PNENrdEPqtPlahSqGymsx7gZrCoN/Lsk="; };
    tsv = { url = "https://github.com/tree-sitter-grammars/tree-sitter-csv"; rev = "f6bf6e35eb0b95fbadea4bb39cb9709507fcb181"; location = "tsv"; };
    tsx = { url = "https://github.com/tree-sitter/tree-sitter-typescript"; rev = "75b3874edb2dc714fb1fd77a32013d0f8699989f"; location = "tsx"; };
    turtle = { url = "https://github.com/GordianDziwis/tree-sitter-turtle"; rev = "7f789ea7ef765080f71a298fc96b7c957fa24422"; };
    twig = { url = "https://github.com/gbprod/tree-sitter-twig"; rev = "2208d2a3c3ee7ef378e97df2e51c18feb7ee9dfc"; };
    typescript = { url = "https://github.com/tree-sitter/tree-sitter-typescript"; rev = "75b3874edb2dc714fb1fd77a32013d0f8699989f"; location = "typescript"; hash="sha256-A0M6IBoY87ekSV4DfGHDU5zzFWdLjGqSyVr6VENgA+s="; };
    typespec = { url = "https://github.com/happenslol/tree-sitter-typespec"; rev = "6775617c3b7b2fe1bdcd39a14ba7de6c94bb4348"; };
    typoscript = { url = "https://github.com/Teddytrombone/tree-sitter-typoscript"; rev = "b5d0162b328ec52cf300054a8a23d47f84f55cb4"; };
    typst = { url = "https://github.com/uben0/tree-sitter-typst"; rev = "46cf4ded12ee974a70bf8457263b67ad7ee0379d"; };
    udev = { url = "https://github.com/tree-sitter-grammars/tree-sitter-udev"; rev = "2fcb563a4d56a6b8e8c129252325fc6335e4acbf"; };
    ungrammar = { url = "https://github.com/tree-sitter-grammars/tree-sitter-ungrammar"; rev = "debd26fed283d80456ebafa33a06957b0c52e451"; };
    unison = { url = "https://github.com/kylegoetz/tree-sitter-unison"; rev = "b08375429ed3a226fd9ed2376c59960bfd3d70b5"; };
    usd = { url = "https://github.com/ColinKennedy/tree-sitter-usd"; rev = "v0.8.1"; };
    uxntal = { url = "https://github.com/tree-sitter-grammars/tree-sitter-uxntal"; rev = "ad9b638b914095320de85d59c49ab271603af048"; };
    v = { url = "https://github.com/vlang/v-analyzer"; rev = "1edcc6f0a634c6943cbd9df748fb3c6d5b94c467"; location = "tree_sitter_v"; };
    vala = { url = "https://github.com/vala-lang/tree-sitter-vala"; rev = "dff1b1cf0c80ce625902b90359dbd50be6bfdbde"; generate = true; };
    vento = { url = "https://github.com/ventojs/tree-sitter-vento"; rev = "edd6596d4b0f392b87fc345dc26d84a6c32f7059"; };
    vhdl = { url = "https://github.com/jpt13653903/tree-sitter-vhdl"; rev = "v2.1.1"; };
    vhs = { url = "https://github.com/charmbracelet/tree-sitter-vhs"; rev = "0c6fae9d2cfc5b217bfd1fe84a7678f5917116db"; };
    vim = { url = "https://github.com/tree-sitter-grammars/tree-sitter-vim"; rev = "70521bc96d5f09e7ac80effe0d563f45b68cdcfc"; };
    vimdoc = { url = "https://github.com/neovim/tree-sitter-vimdoc"; rev = "b2d85c1f9d6a756d1d594c49f20cf1a6ee0da03a"; };
    vrl = { url = "https://github.com/belltoy/tree-sitter-vrl"; rev = "v0.2.0"; };
    vue = { url = "https://github.com/tree-sitter-grammars/tree-sitter-vue"; rev = "ce8011a414fdf8091f4e4071752efc376f4afb08"; };
    wgsl = { url = "https://github.com/szebniok/tree-sitter-wgsl"; rev = "40259f3c77ea856841a4e0c4c807705f3e4a2b65"; generate = true; };
    wgsl_bevy = { url = "https://github.com/tree-sitter-grammars/tree-sitter-wgsl-bevy"; rev = "d9306a798ede627001a8e5752f775858c8edd7e4"; };
    wing = { url = "https://github.com/winglang/tree-sitter-wing"; rev = "76e0c25844a66ebc6e866d690fcc5f4e90698947"; };
    wit = { url = "https://github.com/bytecodealliance/tree-sitter-wit"; rev = "v1.4.0"; };
    wxml = { url = "https://github.com/BlockLune/tree-sitter-wxml"; rev = "1cc1761c8c11cacab5516dbe64e20ee689aa4428"; };
    xcompose = { url = "https://github.com/tree-sitter-grammars/tree-sitter-xcompose"; rev = "a51d6366f041dbefec4da39a7eb3168a9b1cbc0e"; };
    xml = { url = "https://github.com/tree-sitter-grammars/tree-sitter-xml"; rev = "5000ae8f22d11fbe93939b05c1e37cf21117162d"; location = "xml"; };
    xresources = { url = "https://github.com/ValdezFOmar/tree-sitter-xresources"; rev = "v1.0.0"; };
    yaml = { url = "https://github.com/tree-sitter-grammars/tree-sitter-yaml"; rev = "a1c4812a73ec5e089de8e441fdea3a921e8d5079"; hash="sha256-nSpqe3d/8/B/OkboxVo8pSSHgKZiVY/SPojloQoFdx4="; };
    yang = { url = "https://github.com/Hubro/tree-sitter-yang"; rev = "2c0e6be8dd4dcb961c345fa35c309ad4f5bd3502"; generate = true; };
    yuck = { url = "https://github.com/tree-sitter-grammars/tree-sitter-yuck"; rev = "6c60112b3b3e739fb1ca4a8ea4bea2b6ffe11318"; };
    zig = { url = "https://github.com/tree-sitter-grammars/tree-sitter-zig"; rev = "6479aa13f32f701c383083d8b28360ebd682fb7d"; hash="sha256-T9Q6EhJ20tH5v1fUlnNA3UcdX52DMZE/PQjPWQtcHw0="; };
    ziggy = { url = "https://github.com/kristoff-it/ziggy"; rev = "7fc62a537ba3e3a84287025b5b794e0cfaadef2f"; location = "tree-sitter-ziggy"; };
    ziggy_schema = { url = "https://github.com/kristoff-it/ziggy"; rev = "7fc62a537ba3e3a84287025b5b794e0cfaadef2f"; location = "tree-sitter-ziggy-schema"; };
    zsh = { url = "https://github.com/georgeharker/tree-sitter-zsh"; rev = "v0.64.3"; };
  };

  activeParsers =
    if cfg.enableParsers == [ ] then
      cfg.parsers
    else
      lib.filterAttrs (name: _: builtins.elem name cfg.enableParsers) cfg.parsers;

  mkParserDrv = lang: spec:
    let
      subDir = if spec ? location then "/${spec.location}" else "";
      needsGenerate = spec.generate or false;
      hashVal =
        if (spec ? hash && spec.hash != "") then
          spec.hash
        else if (spec ? sha256 && spec.sha256 != "") then
          spec.sha256
        else if cfg.strictHashes then
          throw "myProfiles.treesitter.parsers.${lang}.sha256 wajib diisi agar fetchgit reproducible"
        else
          lib.fakeHash;
      src = pkgs.fetchgit {
        inherit (spec) url rev;
        hash = hashVal;
      };
    in
    pkgs.stdenv.mkDerivation {
      pname = "treesitter-parser-${lang}";
      version = spec.rev;
      inherit src;

      nativeBuildInputs = [
        pkgs.tree-sitter
      ] ++ lib.optionals needsGenerate [
        pkgs.nodejs
      ];

      buildPhase = ''
        runHook preBuild

        repo_root="$PWD"
        src_dir="$repo_root${subDir}"

        (
          cd "$src_dir"

          ${lib.optionalString needsGenerate ''
            tree-sitter generate
          ''}

          test -f "src/parser.c"

          if [ -f "src/scanner.cc" ]; then
            c++ -O2 -shared -fPIC -I"src" "src/parser.c" "src/scanner.cc" -o "$TMPDIR/${lang}.so"
          elif [ -f "src/scanner.c" ]; then
            cc -O2 -shared -fPIC -I"src" "src/parser.c" "src/scanner.c" -o "$TMPDIR/${lang}.so"
          else
            cc -O2 -shared -fPIC -I"src" "src/parser.c" -o "$TMPDIR/${lang}.so"
          fi
        )

        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall

        repo_root="$PWD"
        src_dir="$repo_root${subDir}"

        mkdir -p "$out/lib/nvim/parser" "$out/queries/${lang}"
        cp "$TMPDIR/${lang}.so" "$out/lib/nvim/parser/${lang}.so"
        cp "$TMPDIR/${lang}.so" "$out/${lang}.so"

        # Prioritas query dari repo bahasa (subDir -> repo_root -> queries/<lang>)
        copied_queries=0
        for qdir in \
          "$src_dir/queries/${lang}" \
          "$src_dir/queries" \
          "$repo_root/queries/${lang}" \
          "$repo_root/queries"
        do
          if [ -d "$qdir" ]; then
            if find "$qdir" -maxdepth 1 -type f -name '*.scm' | grep -q .; then
              cp -f "$qdir"/*.scm "$out/queries/${lang}/"
              copied_queries=1
              break
            fi
          fi
        done

        # Fallback jika tidak ada *.scm flat
        if [ "$copied_queries" -eq 0 ] && [ -d "$src_dir/queries" ]; then
          find "$src_dir/queries" -maxdepth 2 -type f -name '*.scm' -exec cp -f {} "$out/queries/${lang}/" \;
        fi

        runHook postInstall
      '';
    };

  parserDrvs = lib.mapAttrs mkParserDrv activeParsers;

  treesitterRuntime = pkgs.stdenv.mkDerivation {
    pname = "nvim-0.14-treesitter-runtime";
    version = "0.14.0-dev";

    dontUnpack = true;

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/lib/nvim/parser" "$out/queries"

      ${lib.concatMapStringsSep "\n" (lang:
        let
          drv = parserDrvs.${lang};
        in ''
          cp -f "${drv}/lib/nvim/parser/${lang}.so" "$out/lib/nvim/parser/${lang}.so"

          if [ -d "${drv}/queries/${lang}" ] && find "${drv}/queries/${lang}" -type f -name '*.scm' | grep -q .; then
            mkdir -p "$out/queries/${lang}"
            cp -f "${drv}/queries/${lang}"/*.scm "$out/queries/${lang}/"
          fi
        ''
      ) (builtins.attrNames parserDrvs)}

      so_count=$(find "$out/lib/nvim/parser" -type f -name '*.so' | wc -l)
      if [ "$so_count" -eq 0 ]; then
        echo "ERROR: tidak ada parser (.so) yang ter-build" >&2
        exit 1
      fi

      ${lib.optionalString cfg.requireQueries ''
        scm_count=$(find "$out/queries" -type f -name '*.scm' | wc -l)
        if [ "$scm_count" -eq 0 ]; then
          echo "ERROR: tidak ada queries (.scm) di $out/queries dari repo bahasa" >&2
          exit 1
        fi
      ''}

      runHook postInstall
    '';

    meta = with lib; {
      description = "Source-built Tree-sitter parsers (.so) and per-language queries (.scm) from upstream grammar repos";
      platforms = platforms.unix;
      license = licenses.asl20;
    };
  };
in
{
  options.myProfiles.treesitter = {
    enable = lib.mkEnableOption "Source-built Tree-sitter grammars (.so) and queries (.scm)";

    strictHashes = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Fail evaluation if any active parser is missing sha256/hash. When false, falls back to lib.fakeHash for FOD hash discovery.";
    };

    requireQueries = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Fail runtime build if no .scm query files were found inside upstream language repositories.";
    };

    enableParsers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [
        "lua"
        "go"
        "rust"
        "markdown"
        "markdown_inline"
        "php"
        "typescript"
        "python"
        "nix"
        "zig"
        "bash"
        "json"
        "yaml"
        "toml"
      ];
      description = "Subset of parser names to build; empty list builds all entries in parsers.";
    };

    parsers = lib.mkOption {
      type = lib.types.attrsOf lib.types.attrs;
      default = parserSpecs;
      description = "Parser map extracted from nvim-treesitter parsers.lua (url, rev, optional location, generate, sha256/hash).";
    };

    package = lib.mkOption {
      type = lib.types.package;
      default = treesitterRuntime;
      description = "Bundled Neovim 0.14.0-dev runtime with lib/nvim/parser/*.so and queries/*/*.scm sourced from each language repo.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cfg.package
      pkgs.tree-sitter
    ];

    environment.variables = {
      NVIM_TREESITTER_RUNTIME = "${cfg.package}";
    };
  };
}
