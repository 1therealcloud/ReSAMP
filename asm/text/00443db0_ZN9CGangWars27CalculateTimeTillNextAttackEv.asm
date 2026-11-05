.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858c20:byte
extern unk_858c7c:byte
extern unk_8598b4:byte
extern unk_8598b8:byte
public _ZN9CGangWars27CalculateTimeTillNextAttackEv
.text segment byte public use32 'CODE'
_ZN9CGangWars27CalculateTimeTillNextAttackEv:
push ecx
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c20]
fmul dword ptr ds:[unk_8598b8]
fadd dword ptr ds:[unk_8598b4]
add esp, 4
jmp near ptr __ftol2
db 090h,090h
.text ends
end
