.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858ce8:byte
extern unk_859994:byte
public sub_50e090
.text segment byte public use32 'CODE'
sub_50e090:
push ecx
push esi
mov esi, ecx
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_859994]
fadd dword ptr ds:[unk_858b1c]
fmul dword ptr [esi + 018h]
fstp dword ptr [esi + 018h]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858b8c]
fmul dword ptr [esi + 01Ch]
fstp dword ptr [esi + 01Ch]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858b8c]
fmul dword ptr [esi + 020h]
fstp dword ptr [esi + 020h]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858b8c]
fmul dword ptr [esi + 024h]
fstp dword ptr [esi + 024h]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ce8]
fadd dword ptr ds:[unk_858b8c]
fmul dword ptr [esi + 028h]
fstp dword ptr [esi + 028h]
pop esi
pop ecx
ret
.text ends
end
