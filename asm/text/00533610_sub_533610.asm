.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrNodeSingleLinkdlEPv:near
public sub_533610
public loc_533620
public loc_533632
public loc_533649
public loc_533653
public loc_53365d
.text segment byte public use32 'CODE'
sub_533610:
push esi
mov esi, dword ptr [ecx]
mov eax, esi
xor edx, edx
test eax, eax
je short loc_53365d
push edi
mov edi, dword ptr [esp + 0Ch]
loc_533620:
cmp dword ptr [eax], edi
je short loc_533632
mov edx, eax
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_533620
pop edi
pop esi
ret 4
loc_533632:
cmp esi, eax
jne short loc_533649
mov edx, dword ptr [eax + 4]
push eax
mov dword ptr [ecx], edx
call near ptr _ZN18CPtrNodeSingleLinkdlEPv
add esp, 4
pop edi
pop esi
ret 4
loc_533649:
test edx, edx
je short loc_533653
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
loc_533653:
push eax
call near ptr _ZN18CPtrNodeSingleLinkdlEPv
add esp, 4
pop edi
loc_53365d:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
