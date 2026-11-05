.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr8ReadLineEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDataDecision:byte
extern aR:byte
extern aSD_0:byte
extern gta_empty_string:byte
extern sscanf:near
public _ZN19CDecisionMakerTypes16LoadEventIndicesEPiPKc
public loc_5bba56
public loc_5bba89
public loc_5bbaa0
.text segment byte public use32 'CODE'
_ZN19CDecisionMakerTypes16LoadEventIndicesEPiPKc:
sub esp, 0204h
push ebx
mov ebx, dword ptr [esp + 020Ch]
push esi
push edi
xor eax, eax
mov ecx, 060h
mov edi, ebx
push offset gta_empty_string
rep stosd
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset aDataDecision
call near ptr _ZN8CFileMgr6SetDirEPKc
mov eax, dword ptr [esp + 0220h]
push offset aR
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push offset gta_empty_string
mov edi, eax
call near ptr _ZN8CFileMgr6SetDirEPKc
push 0100h
lea ecx, [esp + 028h]
push ecx
push edi
xor esi, esi
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 020h
test al, al
je short loc_5bbaa0
loc_5bba56:
mov al, byte ptr [esp + 010h]
test al, al
je short loc_5bba89
cmp al, 0Ah
je short loc_5bba89
lea edx, [esp + 0Ch]
push edx
lea eax, [esp + 0114h]
push eax
lea ecx, [esp + 018h]
push offset aSD_0
push ecx
call near ptr sscanf
mov edx, dword ptr [esp + 01Ch]
add esp, 010h
mov dword ptr [ebx + edx*4], esi
inc esi
loc_5bba89:
push 0100h
lea eax, [esp + 014h]
push eax
push edi
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 0Ch
test al, al
jne short loc_5bba56
loc_5bbaa0:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebx
add esp, 0204h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
