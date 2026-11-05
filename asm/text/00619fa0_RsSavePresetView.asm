.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CameraElAzPosFromLTM:near
extern _NumPresetViews:byte
extern _RsErrorMessage:near
extern _RsLoadPresetViews:near
extern _RsSetPresetView:near
extern _RwEngineInstance:byte
extern _RwOsGetFileInterface:near
extern _ViewsFileName:byte
extern _psErrorMessage:near
extern _psPathnameCreate:near
extern _psPathnameDestroy:near
extern a0_6f0_6f0_6f0_:byte
extern aA:byte
extern aCannotOpenPres:byte
extern aCannotWriteToP:byte
extern aView:byte
extern unk_c1705c:byte
extern unk_c17060:byte
public _RsSavePresetView
public loc_61a0c2
public loc_61a0d3
public loc_61a0e7
public loc_61a108
public loc_61a120
.text segment byte public use32 'CODE'
_RsSavePresetView:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 041Ch
push ebx
push esi
push edi
xor edi, edi
mov dword ptr [esp + 010h], edi
call near ptr _RwOsGetFileInterface
mov esi, eax
test esi, esi
je near ptr loc_61a120
push offset _ViewsFileName
call near ptr _psPathnameCreate
mov edi, eax
push offset aA
push edi
call dword ptr [esi + 4]
mov ebx, eax
push edi
mov dword ptr [esp + 024h], ebx
call near ptr _psPathnameDestroy
add esp, 010h
test ebx, ebx
je near ptr loc_61a0e7
lea eax, [esp + 0Ch]
push eax
mov eax, dword ptr [ebp + 8]
lea edi, [esp + 020h]
lea ebx, [esp + 01Ch]
call near ptr _CameraElAzPosFromLTM
mov ecx, dword ptr ds:[_NumPresetViews]
mov edi, dword ptr [ebp + 8]
fld dword ptr [edi + 084h]
add esp, 4
push ecx
mov eax, dword ptr ds:[_RwEngineInstance]
push offset aView
sub esp, 038h
fstp qword ptr [esp + 030h]
fld dword ptr [edi + 080h]
lea edx, [esp + 068h]
fstp qword ptr [esp + 028h]
fld dword ptr [esp + 058h]
fstp qword ptr [esp + 020h]
fld dword ptr [esp + 04Ch]
fstp qword ptr [esp + 018h]
fld dword ptr [esp + 064h]
fstp qword ptr [esp + 010h]
fld dword ptr [esp + 060h]
fstp qword ptr [esp + 8]
fld dword ptr [esp + 05Ch]
fstp qword ptr [esp]
push offset a0_6f0_6f0_6f0_
push edx
call dword ptr [eax + 0F0h]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 070h]
push ecx
call dword ptr [edx + 0120h]
mov eax, dword ptr [esp + 060h]
add esp, 04Ch
push eax
lea ecx, [esp + 02Ch]
push ecx
call dword ptr [esi + 018h]
add esp, 8
test eax, eax
jle short loc_61a0c2
call near ptr _RsLoadPresetViews
mov ebx, eax
test ebx, ebx
je short loc_61a0d3
mov edx, dword ptr ds:[_NumPresetViews]
dec edx
push edx
push edi
call near ptr _RsSetPresetView
mov eax, dword ptr [esp + 01Ch]
add esp, 8
push eax
call dword ptr [esi + 8]
add esp, 4
mov eax, ebx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_61a0c2:
push offset aCannotWriteToP
call near ptr _RsErrorMessage
mov ebx, dword ptr [esp + 014h]
add esp, 4
loc_61a0d3:
mov eax, dword ptr [esp + 014h]
push eax
call dword ptr [esi + 8]
add esp, 4
mov eax, ebx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_61a0e7:
mov eax, dword ptr ds:[unk_c1705c]
test eax, eax
mov dword ptr [esp + 0Ch], 0420h
je short loc_61a108
lea ecx, [esp + 0Ch]
push ecx
push 01Dh
call dword ptr ds:[unk_c17060]
add esp, 8
loc_61a108:
push offset aCannotOpenPres
call near ptr _psErrorMessage
mov eax, dword ptr [esp + 014h]
add esp, 4
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_61a120:
mov eax, edi
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
