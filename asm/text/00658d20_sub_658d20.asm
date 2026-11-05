.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern unk_858b8c:byte
public sub_658d20
.text segment byte public use32 'CODE'
sub_658d20:
sub esp, 018h
push esi
push edi
mov edi, dword ptr [esp + 028h]
push 0
push 029h
lea eax, [esp + 01Ch]
mov esi, ecx
push eax
mov ecx, edi
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
push 0
push 033h
lea ecx, [esp + 010h]
push ecx
mov ecx, edi
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
fld dword ptr [esp + 8]
fadd dword ptr [esp + 014h]
add esi, 01Ch
fld dword ptr [esp + 0Ch]
pop edi
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
mov dword ptr [esi], edx
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esi + 4], eax
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 8], ecx
pop esi
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
