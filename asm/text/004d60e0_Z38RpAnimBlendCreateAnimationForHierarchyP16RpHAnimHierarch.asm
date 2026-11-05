.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimAnimationCreate:near
public _Z38RpAnimBlendCreateAnimationForHierarchyP16RpHAnimHierarchy
public loc_4d60e9
public loc_4d6106
.text segment byte public use32 'CODE'
_Z38RpAnimBlendCreateAnimationForHierarchyP16RpHAnimHierarchy:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_4d60e9
ret
loc_4d60e9:
push esi
mov esi, dword ptr [eax + 4]
push 0
push 0
push 0
push 0253F2FBh
call near ptr _RtAnimAnimationCreate
add esp, 010h
test eax, eax
jne short loc_4d6106
pop esi
ret
loc_4d6106:
lea ecx, [esi + esi*1]
mov dword ptr [eax + 4], ecx
pop esi
ret
db 090h,090h
.text ends
end
