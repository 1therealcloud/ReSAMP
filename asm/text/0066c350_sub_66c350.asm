.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern unk_8595ec:byte
public sub_66c350
.text segment byte public use32 'CODE'
sub_66c350:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, ecx
mov eax, dword ptr [edi + 010h]
fld dword ptr [eax + 024h]
mov ecx, dword ptr [eax + 020h]
mov dl, byte ptr [eax + 032h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 028h]
mov byte ptr [esi + 02Fh], dl
mov eax, dword ptr [edi + 0Ch]
mov edx, dword ptr [esi]
push 0
mov dword ptr [esi + 078Ch], eax
sub esp, 0Ch
mov dword ptr [esp + 018h], ecx
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call dword ptr [edx + 038h]
mov edx, dword ptr [edi + 010h]
fld dword ptr [edx + 02Ch]
push esi
fmul dword ptr ds:[unk_8595ec]
fst dword ptr [esi + 0558h]
fstp dword ptr [esi + 055Ch]
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi + 01Ch]
or edx, 040000h
push esi
mov dword ptr [esi + 01Ch], edx
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 8
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
