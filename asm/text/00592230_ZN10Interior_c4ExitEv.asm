.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c9UnfurnishEv:near
extern _ZN8CPickups19RemovePickUpsInAreaEffffff:near
extern unk_858b40:byte
public _ZN10Interior_c4ExitEv
.text segment byte public use32 'CODE'
_ZN10Interior_c4ExitEv:
sub esp, 0Ch
push esi
mov esi, ecx
lea eax, [esi + 048h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], eax
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_858b40]
sub esp, 018h
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fadd dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 020h]
fsub dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_858b40]
fstp dword ptr [esp]
call near ptr _ZN8CPickups19RemovePickUpsInAreaEffffff
add esp, 018h
mov ecx, esi
pop esi
add esp, 0Ch
jmp near ptr _ZN10Interior_c9UnfurnishEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
