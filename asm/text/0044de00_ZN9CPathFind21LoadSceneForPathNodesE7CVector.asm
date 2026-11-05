.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern sub_44db60:near
extern unk_96efd0:byte
extern unk_96f010:byte
public _ZN9CPathFind21LoadSceneForPathNodesE7CVector
public loc_44de40
public loc_44de48
public loc_44de59
.text segment byte public use32 'CODE'
_ZN9CPathFind21LoadSceneForPathNodesE7CVector:
push ebx
push ebp
push esi
push edi
mov edx, ecx
xor eax, eax
push 043AF0000h
mov ecx, 010h
mov edi, offset unk_96efd0
rep stosd
mov ecx, dword ptr [esp + 018h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 8], ecx
mov ecx, edx
call near ptr sub_44db60
xor ebp, ebp
mov ebx, offset unk_96efd0
loc_44de40:
xor esi, esi
lea edi, [ebp + 063A7h]
loc_44de48:
cmp byte ptr [esi + ebx*1], 0
je short loc_44de59
push 0
push edi
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_44de59:
inc esi
add edi, 8
cmp esi, 8
jl short loc_44de48
add ebx, 8
inc ebp
cmp ebx, offset unk_96f010
jl short loc_44de40
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
