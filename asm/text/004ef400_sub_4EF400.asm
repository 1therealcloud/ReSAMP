.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d7e40:near
public _sub_4EF400
public loc_4ef40e
.text segment byte public use32 'CODE'
_sub_4EF400:
push esi
mov esi, ecx
test byte ptr [esi + 056h], 1
je short loc_4ef40e
fld dword ptr [esi + 064h]
pop esi
ret
loc_4ef40e:
fld dword ptr [esi + 050h]
mov eax, dword ptr [esi + 040h]
push ecx
mov ecx, dword ptr [esi + 044h]
fstp dword ptr [esp]
fld dword ptr [esi + 048h]
push eax
push ecx
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esi + 04Ch]
fstp dword ptr [esp]
call near ptr sub_4d7e40
fmul dword ptr [esi + 064h]
add esp, 014h
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
