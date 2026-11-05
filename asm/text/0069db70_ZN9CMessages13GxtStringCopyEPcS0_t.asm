.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CMessages13GxtStringCopyEPcS0_t
public loc_69db90
public loc_69dba6
public loc_69dbb0
public loc_69dbc2
public loc_69dbc3
.text segment byte public use32 'CODE'
_ZN9CMessages13GxtStringCopyEPcS0_t:
movzx eax, word ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 0Ch]
xor ecx, ecx
test ebx, ebx
push esi
mov esi, dword ptr [esp + 0Ch]
jne short loc_69dba6
lea edx, [eax - 1]
test edx, edx
jle short loc_69dbc3
xor eax, eax
mov edi, edi
loc_69db90:
inc ecx
mov byte ptr [eax + esi*1], 0
movzx eax, cx
cmp eax, edx
jl short loc_69db90
movzx eax, cx
mov byte ptr [eax + esi*1], 0
pop esi
pop ebx
ret
loc_69dba6:
push edi
lea edi, [eax - 1]
test edi, edi
jle short loc_69dbc2
xor eax, eax
loc_69dbb0:
mov dl, byte ptr [eax + ebx*1]
test dl, dl
je short loc_69dbc2
inc ecx
mov byte ptr [eax + esi*1], dl
movzx eax, cx
cmp eax, edi
jl short loc_69dbb0
loc_69dbc2:
pop edi
loc_69dbc3:
movzx eax, cx
mov byte ptr [eax + esi*1], 0
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
