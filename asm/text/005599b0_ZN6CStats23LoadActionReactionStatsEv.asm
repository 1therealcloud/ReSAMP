.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN6CStats17StatReactionValueE:byte
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDSF:byte
extern aDataAr_stats_d:byte
extern gta_empty_string:byte
extern mode:byte
extern sscanf:near
public _ZN6CStats23LoadActionReactionStatsEv
public loc_5599f0
public loc_559a27
public loc_559a34
.text segment byte public use32 'CODE'
_ZN6CStats23LoadActionReactionStatsEv:
sub esp, 058h
push esi
push offset gta_empty_string
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset mode
push offset aDataAr_stats_d
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 010h
test eax, eax
je short loc_559a34
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5599f0:
mov cl, byte ptr [eax]
cmp cl, 023h
je short loc_559a27
test cl, cl
je short loc_559a27
lea ecx, [esp + 4]
push ecx
lea edx, [esp + 010h]
push edx
lea ecx, [esp + 010h]
push ecx
push offset aDSF
push eax
call near ptr sscanf
fld dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [edx*4 + _ZN6CStats17StatReactionValueE]
add esp, 014h
loc_559a27:
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne short loc_5599f0
loc_559a34:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
add esp, 058h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
