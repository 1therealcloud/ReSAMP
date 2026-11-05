.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN9CColModel22RemoveCollisionVolumesEv:near
extern _ZN9CColStore11ms_pColPoolE:byte
public sub_410730
public loc_410749
public loc_410752
public loc_410762
public loc_41078b
public loc_410794
.text segment byte public use32 'CODE'
sub_410730:
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov ecx, dword ptr [eax + 4]
push ebx
mov ebx, dword ptr [esp + 8]
cmp byte ptr [ecx + ebx*1], 0
push esi
push edi
jns short loc_410749
xor esi, esi
jmp short loc_410752
loc_410749:
mov ecx, dword ptr [eax]
mov esi, ebx
imul esi, esi, 02Ch
add esi, ecx
loc_410752:
movsx edi, word ptr [esi + 022h]
movsx edx, word ptr [esi + 024h]
cmp edi, edx
mov byte ptr [esi + 028h], 0
jg short loc_410794
loc_410762:
mov eax, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test eax, eax
je short loc_41078b
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_41078b
mov al, byte ptr [eax + 012h]
shr al, 7
test al, 1
je short loc_41078b
movzx edx, byte ptr [ecx + 028h]
cmp edx, ebx
jne short loc_41078b
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
loc_41078b:
movsx eax, word ptr [esi + 024h]
inc edi
cmp edi, eax
jle short loc_410762
loc_410794:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
