.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysical10ApplySpeedEv:near
extern fMinusOne:byte
public sub_548320
.text segment byte public use32 'CODE'
sub_548320:
push esi
mov esi, ecx
fld dword ptr [esi + 044h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 044h]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 048h]
fld dword ptr [esi + 04Ch]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 04Ch]
fld dword ptr [esi + 050h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 050h]
fld dword ptr [esi + 054h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 054h]
fld dword ptr [esi + 058h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 058h]
call near ptr _ZN9CPhysical10ApplySpeedEv
fld dword ptr [esi + 044h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 044h]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 048h]
fld dword ptr [esi + 04Ch]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 04Ch]
fld dword ptr [esi + 050h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 050h]
fld dword ptr [esi + 054h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 054h]
fld dword ptr [esi + 058h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 058h]
mov eax, dword ptr [esi + 01Ch]
and eax, 0FFFFFFDFh
mov dword ptr [esi + 01Ch], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
