.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPositionVector:near
extern _ZN10CStreaming9LoadSceneERK7CVector:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aFFF_0:byte
extern aPlayercoords_tx:byte
extern aR:byte
extern sscanf:near
public _Z20ReadPlayerCoordsFilev
public loc_5bd818
public loc_5bd819
public loc_5bd822
.text segment byte public use32 'CODE'
_Z20ReadPlayerCoordsFilev:
sub esp, 0Ch
push esi
push offset aR
push offset aPlayercoords_tx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
add esp, 8
test esi, esi
jle short loc_5bd822
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 010h]
push edx
lea ecx, [esp + 010h]
push ecx
push offset aFFF_0
push eax
call near ptr sscanf
add esp, 018h
cmp eax, 3
jne short loc_5bd819
push edi
mov edi, dword ptr ds:[_ZN6CWorld7PlayersE]
test edi, edi
je short loc_5bd818
lea edx, [esp + 8]
push edx
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
add esp, 4
lea eax, [esp + 8]
push eax
mov ecx, edi
call near ptr CPlaceable__SetPositionVector
loc_5bd818:
pop edi
loc_5bd819:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_5bd822:
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
