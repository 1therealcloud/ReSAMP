.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DeleteObject@4:byte
public sub_781b9e
public loc_781bae
.text segment byte public use32 'CODE'
sub_781b9e:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_781bae
push eax
call dword ptr ds:[__imp__DeleteObject@4]
loc_781bae:
and dword ptr [esi], 0
and dword ptr [esi + 4], 0
and dword ptr [esi + 8], 0
xor eax, eax
pop esi
ret
.text ends
end
