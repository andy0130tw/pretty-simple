module Reactor where

import GHC.Wasm.Prim
import Data.Text (unpack)
import Data.Text.Lazy (toStrict)
import Text.Pretty.Simple (pStringOpt, OutputOptions(..), defaultOutputOptionsDarkBg)

foreign export javascript "pretty"
  pretty :: JSVal -> JSString -> IO JSString

foreign import javascript unsafe "$1.indentAmount ?? 4"
  jsOptGetIndentAmount :: JSVal -> IO Int

foreign import javascript unsafe "$1.pageWidth ?? 80"
  jsOptGetPageWidth :: JSVal -> IO Int

foreign import javascript unsafe "$1.compact ?? false"
  jsOptGetCompact :: JSVal -> IO Bool

foreign import javascript unsafe "$1.compactParens ?? false"
  jsOptGetCompactParens :: JSVal -> IO Bool

foreign import javascript unsafe "$1.initialIndent ?? 0"
  jsOptGetInitialIndent :: JSVal -> IO Int


pretty :: JSVal -> JSString -> IO JSString
pretty jsOpts s = do
  let input = fromJSString s

  ind   <- jsOptGetIndentAmount  jsOpts
  pw    <- jsOptGetPageWidth     jsOpts
  comp  <- jsOptGetCompact       jsOpts
  compP <- jsOptGetCompactParens jsOpts
  iind  <- jsOptGetInitialIndent jsOpts

  let opts = defaultOutputOptionsDarkBg {
    outputOptionsIndentAmount  = ind
  , outputOptionsPageWidth     = pw
  , outputOptionsCompact       = comp
  , outputOptionsCompactParens = compP
  , outputOptionsInitialIndent = iind
  }

  let output = pStringOpt opts input
  return . toJSString . unpack . toStrict $ output
