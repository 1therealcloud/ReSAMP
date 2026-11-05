.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIasin:near
extern _radToDeg:byte
public _ZN16cHandlingDataMgr27ConvertBikeDataToWorldUnitsEP17tBikeHandlingData
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr27ConvertBikeDataToWorldUnitsEP17tBikeHandlingData:
push esi
mov esi, dword ptr [esp + 8]
fld dword ptr [esi + 014h]
call near ptr __CIasin
fmul dword ptr ds:[_radToDeg]
fstp dword ptr [esi + 014h]
fld dword ptr [esi + 018h]
fmul dword ptr ds:[_radToDeg]
fstp dword ptr [esi + 018h]
fld dword ptr [esi + 02Ch]
call near ptr __CIasin
fmul dword ptr ds:[_radToDeg]
fstp dword ptr [esi + 02Ch]
fld dword ptr [esi + 030h]
call near ptr __CIasin
fmul dword ptr ds:[_radToDeg]
fstp dword ptr [esi + 030h]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
