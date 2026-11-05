.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15InteriorGroup_c10SetupPathsEv:near
extern _ZN15InteriorGroup_c10UpdatePedsEv:near
extern _ZN15InteriorGroup_c13CalcIsVisibleEv:near
extern _ZN15InteriorGroup_c9SetupPedsEv:near
extern sub_5950d0:near
public _ZN15InteriorGroup_c6UpdateEv
public loc_596903
public loc_596914
public loc_59691e
public loc_596925
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c6UpdateEv:
push esi
mov esi, ecx
call near ptr _ZN15InteriorGroup_c13CalcIsVisibleEv
mov al, byte ptr [esi + 0B8h]
test al, al
jne short loc_596903
mov ecx, esi
call near ptr _ZN15InteriorGroup_c10SetupPathsEv
mov al, byte ptr [esi + 0B8h]
test al, al
je short loc_596914
loc_596903:
mov al, byte ptr [esi + 0B9h]
test al, al
jne short loc_59691e
mov ecx, esi
call near ptr _ZN15InteriorGroup_c9SetupPedsEv
loc_596914:
mov al, byte ptr [esi + 0B9h]
test al, al
je short loc_596925
loc_59691e:
mov ecx, esi
call near ptr _ZN15InteriorGroup_c10UpdatePedsEv
loc_596925:
mov ecx, esi
pop esi
jmp near ptr sub_5950d0
db 090h,090h,090h
.text ends
end
