.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
extern unk_8aa5b8:byte
extern unk_8abbd8:byte
public _ZN12CAnimManager18GetFirstAssocGroupEPKc
public loc_4d39c0
public loc_4d39e3
.text segment byte public use32 'CODE'
_ZN12CAnimManager18GetFirstAssocGroupEPKc:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
xor edi, edi
mov esi, offset unk_8aa5b8
mov edi, edi
loc_4d39c0:
push ebx
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_4d39e3
add esi, 030h
inc edi
cmp esi, offset unk_8abbd8
jl short loc_4d39c0
pop edi
pop esi
mov eax, 076h
pop ebx
ret
loc_4d39e3:
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
