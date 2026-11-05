.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern unk_85862c:byte
extern unk_858b44:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c7c:byte
extern unk_858c80:byte
extern unk_858ccc:byte
extern unk_859000:byte
extern unk_866c50:byte
extern unk_872838:byte
extern unk_87283c:byte
extern unk_c6c158:byte
extern unk_c6c2b8:byte
extern unk_c6c2bc:byte
extern unk_c6c2c0:byte
extern unk_c6d320:byte
extern unk_c6d898:byte
extern unk_c6de10:byte
extern unk_c6e394:byte
public sub_713760
public loc_713766
public loc_71377e
public loc_7138ca
.text segment byte public use32 'CODE'
sub_713760:
sub esp, 010h
push esi
xor esi, esi
loc_713766:
mov al, byte ptr [esi + unk_c6c158]
test al, al
je short loc_71377e
inc esi
cmp esi, 015Eh
jl short loc_713766
pop esi
add esp, 010h
ret
loc_71377e:
cmp esi, -1
je near ptr loc_7138ca
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
lea edi, [esi + esi*2]
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
shl edi, 2
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_87283c]
fsub dword ptr ds:[unk_866c50]
fstp dword ptr [edi + unk_c6c2b8]
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_87283c]
fsub dword ptr ds:[unk_866c50]
fstp dword ptr [edi + unk_c6c2bc]
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_85862c]
fsub dword ptr ds:[unk_858c80]
fstp dword ptr [edi + unk_c6c2c0]
fld dword ptr [esp + 0Ch]
fadd dword ptr [edi + unk_c6c2b8]
fstp dword ptr [edi + unk_c6c2b8]
fld dword ptr [esp + 010h]
fadd dword ptr [edi + unk_c6c2bc]
fstp dword ptr [edi + unk_c6c2bc]
fld dword ptr [esp + 014h]
fadd dword ptr [edi + unk_c6c2c0]
fstp dword ptr [edi + unk_c6c2c0]
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b44]
fadd dword ptr ds:[unk_858b90]
fstp dword ptr [esi*4 + unk_c6d320]
mov dword ptr [esi*4 + unk_c6d898], 03F800000h
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ccc]
fadd dword ptr ds:[unk_859000]
fstp dword ptr [esi*4 + unk_c6de10]
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
pop edi
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_872838]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esi*4 + unk_c6e394]
mov byte ptr [esi + unk_c6c158], 1
loc_7138ca:
pop esi
add esp, 010h
ret
db 090h
.text ends
end
