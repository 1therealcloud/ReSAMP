.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CRoadBlocks14RoadBlockNodesE:byte
public sub_84a640
public loc_84a650
.text segment byte public use32 'CODE'
sub_84a640:
mov eax, offset _ZN11CRoadBlocks14RoadBlockNodesE
mov ecx, 0145h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_84a650:
mov word ptr [eax], 0FFFFh
add eax, 4
dec ecx
jne short loc_84a650
ret
db 090h,090h,090h,090h
.text ends
end
