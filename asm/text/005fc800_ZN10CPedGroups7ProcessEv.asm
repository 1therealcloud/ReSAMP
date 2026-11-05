.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups19ms_iNoOfPlayerKillsE:byte
extern _ZN10CPedGroups22ms_bIsPlayerOnAMissionE:byte
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN19CPedGroupMembership7ProcessEv:near
extern _ZN21CPedGroupIntelligence7ProcessEv:near
extern sub_5fb790:near
extern unk_c098e0:byte
extern unk_c098e1:byte
extern unk_c098e2:byte
extern unk_c098e3:byte
extern unk_c098e4:byte
extern unk_c098e6:byte
extern unk_c09950:byte
extern unk_c09be8:byte
extern unk_c09bf0:byte
extern unk_c09ebc:byte
extern unk_c09ec4:byte
extern unk_c0a190:byte
extern unk_c0a198:byte
extern unk_c0a464:byte
extern unk_c0a46c:byte
extern unk_c0a738:byte
extern unk_c0a740:byte
extern unk_c0aa0c:byte
extern unk_c0aa14:byte
extern unk_c0ace0:byte
extern unk_c0ace8:byte
extern unk_c0afb4:byte
extern unk_c0afbc:byte
extern unk_c0aff0:byte
public _ZN10CPedGroups7ProcessEv
public loc_5fc810
public loc_5fc835
public loc_5fc83b
public loc_5fc841
public loc_5fc847
public loc_5fc84d
public loc_5fc853
public loc_5fc859
public loc_5fc85f
public loc_5fc879
public loc_5fc8a1
public loc_5fc8bf
public loc_5fc8d6
public loc_5fc8e3
public loc_5fc8e8
public loc_5fc8fd
public loc_5fc912
public loc_5fc927
public loc_5fc93c
public loc_5fc953
public loc_5fc964
public loc_5fc97c
public loc_5fc98d
public loc_5fc9a6
.text segment byte public use32 'CODE'
_ZN10CPedGroups7ProcessEv:
push ebx
push esi
push edi
xor ebx, ebx
xor edi, edi
mov esi, offset unk_c09950
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5fc810:
cmp byte ptr [edi + unk_c098e0], bl
je short loc_5fc879
lea ecx, [esi - 028h]
call near ptr _ZN19CPedGroupMembership7ProcessEv
mov ecx, esi
call near ptr _ZN21CPedGroupIntelligence7ProcessEv
mov ecx, dword ptr [esi - 024h]
xor eax, eax
cmp ecx, ebx
je short loc_5fc835
mov eax, 1
loc_5fc835:
cmp dword ptr [esi - 020h], ebx
je short loc_5fc83b
inc eax
loc_5fc83b:
cmp dword ptr [esi - 01Ch], ebx
je short loc_5fc841
inc eax
loc_5fc841:
cmp dword ptr [esi - 018h], ebx
je short loc_5fc847
inc eax
loc_5fc847:
cmp dword ptr [esi - 014h], ebx
je short loc_5fc84d
inc eax
loc_5fc84d:
cmp dword ptr [esi - 010h], ebx
je short loc_5fc853
inc eax
loc_5fc853:
cmp dword ptr [esi - 0Ch], ebx
je short loc_5fc859
inc eax
loc_5fc859:
cmp dword ptr [esi - 8], ebx
je short loc_5fc85f
inc eax
loc_5fc85f:
cmp eax, ebx
jne short loc_5fc879
cmp byte ptr [edi + unk_c098e0], bl
je short loc_5fc879
lea ecx, [esi - 030h]
mov byte ptr [edi + unk_c098e0], bl
call near ptr sub_5fb790
loc_5fc879:
add esi, 02D4h
inc edi
cmp esi, offset unk_c0aff0
jl short loc_5fc810
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
je short loc_5fc8a1
cmp byte ptr ds:[_ZN10CPedGroups22ms_bIsPlayerOnAMissionE], bl
jne short loc_5fc8a1
mov dword ptr ds:[_ZN10CPedGroups19ms_iNoOfPlayerKillsE], ebx
jmp short loc_5fc8e3
loc_5fc8a1:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne short loc_5fc8bf
cmp byte ptr ds:[_ZN10CPedGroups22ms_bIsPlayerOnAMissionE], bl
je short loc_5fc8bf
mov dword ptr ds:[_ZN10CPedGroups19ms_iNoOfPlayerKillsE], ebx
mov eax, 0FFFFFFFFh
jmp short loc_5fc8e8
loc_5fc8bf:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
je short loc_5fc8d6
cmp dword ptr ds:[_ZN10CPedGroups19ms_iNoOfPlayerKillsE], 8
jne short loc_5fc8d6
or eax, 0FFFFFFFFh
jmp short loc_5fc8e8
loc_5fc8d6:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
je near ptr loc_5fc98d
loc_5fc8e3:
mov eax, 9
loc_5fc8e8:
cmp byte ptr ds:[unk_c098e0], bl
je short loc_5fc8fd
cmp byte ptr ds:[unk_c09bf0], bl
jne short loc_5fc8fd
mov dword ptr ds:[unk_c09be8], eax
loc_5fc8fd:
cmp byte ptr ds:[unk_c098e1], bl
je short loc_5fc912
cmp byte ptr ds:[unk_c09ec4], bl
jne short loc_5fc912
mov dword ptr ds:[unk_c09ebc], eax
loc_5fc912:
cmp byte ptr ds:[unk_c098e2], bl
je short loc_5fc927
cmp byte ptr ds:[unk_c0a198], bl
jne short loc_5fc927
mov dword ptr ds:[unk_c0a190], eax
loc_5fc927:
cmp byte ptr ds:[unk_c098e3], bl
je short loc_5fc93c
cmp byte ptr ds:[unk_c0a46c], bl
jne short loc_5fc93c
mov dword ptr ds:[unk_c0a464], eax
loc_5fc93c:
mov ecx, dword ptr ds:[unk_c098e4]
db 03Ah,0CBh ; cmp cl, bl
je short loc_5fc953
cmp byte ptr ds:[unk_c0a740], bl
jne short loc_5fc953
mov dword ptr ds:[unk_c0a738], eax
loc_5fc953:
db 03Ah,0EBh ; cmp ch, bl
je short loc_5fc964
cmp byte ptr ds:[unk_c0aa14], bl
jne short loc_5fc964
mov dword ptr ds:[unk_c0aa0c], eax
loc_5fc964:
mov cx, word ptr ds:[unk_c098e6]
db 03Ah,0CBh ; cmp cl, bl
je short loc_5fc97c
cmp byte ptr ds:[unk_c0ace8], bl
jne short loc_5fc97c
mov dword ptr ds:[unk_c0ace0], eax
loc_5fc97c:
db 03Ah,0EBh ; cmp ch, bl
je short loc_5fc98d
cmp byte ptr ds:[unk_c0afbc], bl
jne short loc_5fc98d
mov dword ptr ds:[unk_c0afb4], eax
loc_5fc98d:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
setne al
db 03Ah,0C3h ; cmp al, bl
mov byte ptr ds:[_ZN10CPedGroups22ms_bIsPlayerOnAMissionE], al
jne short loc_5fc9a6
mov dword ptr ds:[_ZN10CPedGroups19ms_iNoOfPlayerKillsE], ebx
loc_5fc9a6:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
