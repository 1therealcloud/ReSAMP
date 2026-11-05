.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CTaskComplexPolicePursuit10SetPursuitEP4CPed:near
extern _ZNK25CTaskComplexPolicePursuit13CreateSubTaskEiP4CPed:near
public _ZN25CTaskComplexPolicePursuit18CreateFirstSubTaskEP4CPed
public loc_690907
.text segment byte public use32 'CODE'
_ZN25CTaskComplexPolicePursuit18CreateFirstSubTaskEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
push edi
mov dword ptr [esi + 010h], edi
call near ptr _ZN25CTaskComplexPolicePursuit10SetPursuitEP4CPed
test al, al
mov ecx, esi
push edi
je short loc_690907
push 044Dh
call near ptr _ZNK25CTaskComplexPolicePursuit13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_690907:
mov dl, byte ptr [esi + 0Ch]
and dl, 0FBh
push 0516h
mov byte ptr [esi + 0Ch], dl
call near ptr _ZNK25CTaskComplexPolicePursuit13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
db 090h
.text ends
end
