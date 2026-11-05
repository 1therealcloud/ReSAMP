.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_
public loc_8042e8
.text segment byte public use32 'CODE'
_Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr ds:[_RwEngineInstance]
sub esp, 034h
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push esi
mov esi, dword ptr [esp + 03Ch]
push eax
push esi
push ecx
call dword ptr [edx + 06Ch]
add esp, 0Ch
test eax, eax
jne short loc_8042e8
pop esi
add esp, 034h
ret
loc_8042e8:
mov eax, dword ptr [esp + 027h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 050h]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
or eax, ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [eax], ecx
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 018h]
mov eax, esi
mov dword ptr [ecx], edx
pop esi
add esp, 034h
ret
db 090h,090h,090h,090h,090h
.text ends
end
