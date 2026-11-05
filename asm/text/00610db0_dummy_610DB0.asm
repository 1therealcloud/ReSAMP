.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_86c6c4:byte
extern unk_86c6c8:byte
public dummy_610DB0
.text segment byte public use32 'CODE'
dummy_610DB0:
push ecx
push esi
mov esi, dword ptr ds:[unk_86c6c8]
push edi
mov edi, dword ptr ds:[unk_86c6c4]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
sub esi, edi
mov dword ptr [esp + 8], esi
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 8]
call near ptr __ftol2
add eax, edi
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
