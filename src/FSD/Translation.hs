{-
Copyright (C) 2022 Yuchen Pei.

This file is part of fsd.

fsd is free software: you can redistribute it and/or modify it under
the terms of the GNU Affero General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

fsd is distributed in the hope that it will be useful, but WITHOUT
ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU Affero General
Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with fsd.  If not, see <https://www.gnu.org/licenses/>.

-}

{-# LANGUAGE OverloadedStrings #-}

module FSD.Translation where

import           Data.List.Extra
import           Data.Maybe
import           Data.Text                      ( Text )
import qualified Data.Text                     as T
import           Debian.Control
import           FSD.Control
import           FSD.Types

getTranslation :: Paragraph -> Maybe Translation
getTranslation para = do
  package               <- T.pack <$> fieldValue "Package" para
  (shortDesc, fullDesc) <- fSynFV <$> fieldValue "Description-en" para
  return $ Translation package shortDesc fullDesc

getTranslations :: Control -> [Translation]
getTranslations = catMaybes . fmap getTranslation . unControl
