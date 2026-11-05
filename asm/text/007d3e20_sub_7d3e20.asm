.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIgnoringExtraPng_rea:byte
extern sub_7d3510:near
extern sub_7d6e70:near
extern sub_7e7530:near
public sub_7d3e20
public loc_7d3e44
.text segment byte public use32 'CODE'
sub_7d3e20:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 06Ch], 040h
jne short loc_7d3e44
push esi
call near ptr sub_7e7530
mov eax, dword ptr [esp + 010h]
add esp, 4
push eax
push esi
call near ptr sub_7d6e70
add esp, 8
pop esi
ret
loc_7d3e44:
push offset aIgnoringExtraPng_rea
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esp + 014h]
add esp, 8
push eax
push esi
call near ptr sub_7d6e70
add esp, 8
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
