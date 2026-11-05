.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aFreeDUsedDUsed2:byte
extern sprintf:near
extern unk_b742d8:byte
extern unk_b742dc:byte
extern unk_b74380:byte
extern unk_b74384:byte
extern unk_b74428:byte
extern unk_b7442c:byte
public _Z16PrintNumMatricesPc
public loc_54ec10
public loc_54ec1b
public loc_54ec30
public loc_54ec3b
public loc_54ec50
public loc_54ec5b
.text segment byte public use32 'CODE'
_Z16PrintNumMatricesPc:
mov eax, dword ptr ds:[unk_b74380]
push esi
xor esi, esi
cmp eax, offset unk_b74384
je short loc_54ec1b
nop
loc_54ec10:
mov eax, dword ptr [eax + 050h]
inc esi
cmp eax, offset unk_b74384
jne short loc_54ec10
loc_54ec1b:
mov eax, dword ptr ds:[unk_b742d8]
xor edx, edx
cmp eax, offset unk_b742dc
je short loc_54ec3b
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_54ec30:
mov eax, dword ptr [eax + 050h]
inc edx
cmp eax, offset unk_b742dc
jne short loc_54ec30
loc_54ec3b:
mov eax, dword ptr ds:[unk_b74428]
xor ecx, ecx
cmp eax, offset unk_b7442c
je short loc_54ec5b
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_54ec50:
mov eax, dword ptr [eax + 050h]
inc ecx
cmp eax, offset unk_b7442c
jne short loc_54ec50
loc_54ec5b:
mov eax, dword ptr [esp + 8]
push esi
push edx
push ecx
push offset aFreeDUsedDUsed2
push eax
call near ptr sprintf
add esp, 014h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
