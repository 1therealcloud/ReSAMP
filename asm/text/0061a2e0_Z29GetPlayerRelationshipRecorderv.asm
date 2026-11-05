.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern unk_c17084:byte
public _Z29GetPlayerRelationshipRecorderv
public loc_61a300
public loc_61a318
public loc_61a31f
.text segment byte public use32 'CODE'
_Z29GetPlayerRelationshipRecorderv:
mov eax, dword ptr ds:[unk_c17084]
test eax, eax
jne short loc_61a31f
push 080h
call near ptr _Znwj
add esp, 4
test eax, eax
je short loc_61a318
xor ecx, ecx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_61a300:
mov dword ptr [eax + ecx*8], 0
mov byte ptr [eax + ecx*8 + 4], 0
inc ecx
cmp ecx, 010h
jl short loc_61a300
mov dword ptr ds:[unk_c17084], eax
ret
loc_61a318:
xor eax, eax
mov dword ptr ds:[unk_c17084], eax
loc_61a31f:
ret
.text ends
end
