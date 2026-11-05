.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern fOne:byte
extern fZero:byte
extern unk_86c2a4:byte
public _ZN4CPed18GetBikeRidingSkillEv
public loc_5df54d
public loc_5df55e
.text segment byte public use32 'CODE'
_ZN4CPed18GetBikeRidingSkillEv:
mov eax, dword ptr [ecx + 0480h]
fld dword ptr ds:[fZero]
test eax, eax
je short loc_5df54d
push 0E5h
fstp st(0)
call near ptr _ZN6CStats12GetStatValueEt
fdiv dword ptr ds:[unk_86c2a4]
add esp, 4
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5df55e
fstp st(0)
fld dword ptr ds:[fOne]
ret
loc_5df54d:
cmp byte ptr [ecx + 0484h], 2
jne short loc_5df55e
fstp st(0)
fld dword ptr ds:[fOne]
loc_5df55e:
ret
db 090h
.text ends
end
