.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern unk_858c7c:byte
public _ZN11CHandShaker5ResetEv
.text segment byte public use32 'CODE'
_ZN11CHandShaker5ResetEv:
sub esp, 024h
push esi
mov esi, ecx
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov eax, esi
mov dword ptr [eax], ecx
mov dword ptr [esp + 020h], 0
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esi + 020h]
mov dword ptr [esp + 024h], 0
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov dword ptr [esp + 018h], edx
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 014h]
call near ptr _rand
mov ecx, dword ptr [esi + 018h]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov dword ptr [esp + 8], ecx
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 0Ch]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
add esi, 024h
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 01Ch]
fmul dword ptr [esp + 010h]
mov dword ptr [esi], edx
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 014h]
mov eax, dword ptr [esp + 020h]
fmul dword ptr [esp + 018h]
mov dword ptr [esi + 4], eax
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 8], ecx
pop esi
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
