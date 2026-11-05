.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern _twoPi:byte
extern unk_858c7c:byte
public _ZNK20CPedShelterAttractor21ComputeAttractHeadingEiRf
.text segment byte public use32 'CODE'
_ZNK20CPedShelterAttractor21ComputeAttractHeadingEiRf:
push ecx
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov eax, dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[_twoPi]
fstp dword ptr [eax]
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
