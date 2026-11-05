.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CGame8currAreaE:byte
public _sub_4077C0
public loc_4077d0
public loc_4077e9
public loc_4077f5
public loc_4077fa
.text segment byte public use32 'CODE'
_sub_4077C0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax]
test esi, esi
je short loc_4077fa
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4077d0:
mov ecx, dword ptr [esi]
mov al, byte ptr [ecx + 02Fh]
mov edi, dword ptr ds:[_ZN5CGame8currAreaE]
mov esi, dword ptr [esi + 4]
movzx edx, al
cmp edx, edi
je short loc_4077e9
cmp al, 0Dh
jne short loc_4077f5
loc_4077e9:
mov eax, dword ptr [ecx + 018h]
test eax, eax
jne short loc_4077f5
mov eax, dword ptr [ecx]
call dword ptr [eax + 01Ch]
loc_4077f5:
test esi, esi
jne short loc_4077d0
pop edi
loc_4077fa:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
