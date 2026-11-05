.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern IID_IDirectDraw7:byte
extern __imp_FreeLibrary:byte
extern __imp_GetProcAddress:byte
extern __imp_LoadLibraryA:byte
extern __imp_OutputDebugStringA:byte
extern aD3d8_dll:byte
extern aD3d9_dll_1:byte
extern aDdraw_dll_0:byte
extern aDirectdrawcr_0:byte
extern aDpnhpast_dll:byte
extern aPleaseCheckY_0:byte
extern aPleaseCheckY_1:byte
extern aPleaseCheckY_2:byte
extern aPleaseCheckY_3:byte
extern aPleaseCheckY_4:byte
extern aPleaseCheckYou:byte
public _GetDirectXVersion
public loc_745677
public loc_74569f
public loc_7456cb
public loc_745701
public loc_745733
public loc_745765
.text segment byte public use32 'CODE'
_GetDirectXVersion:
push ecx
push ebp
mov ebp, dword ptr ds:[__imp_LoadLibraryA]
push edi
push offset aDdraw_dll_0
call ebp
mov edi, eax
test edi, edi
jne short loc_745677
push offset aPleaseCheckYou
call dword ptr ds:[__imp_OutputDebugStringA]
pop edi
xor eax, eax
pop ebp
pop ecx
ret
loc_745677:
push offset aDirectdrawcr_0
push edi
call dword ptr ds:[__imp_GetProcAddress]
test eax, eax
jne short loc_74569f
push edi
call dword ptr ds:[__imp_FreeLibrary]
push offset aPleaseCheckY_0
call dword ptr ds:[__imp_OutputDebugStringA]
pop edi
xor eax, eax
pop ebp
pop ecx
ret
loc_74569f:
push 0
push offset IID_IDirectDraw7
lea ecx, [esp + 010h]
push ecx
push 0
call eax
test eax, eax
jge short loc_7456cb
push edi
call dword ptr ds:[__imp_FreeLibrary]
push offset aPleaseCheckY_1
call dword ptr ds:[__imp_OutputDebugStringA]
pop edi
xor eax, eax
pop ebp
pop ecx
ret
loc_7456cb:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax]
push ebx
push esi
push eax
call dword ptr [edx + 8]
push offset aD3d8_dll
call ebp
mov ebx, eax
test ebx, ebx
jne short loc_745701
push edi
call dword ptr ds:[__imp_FreeLibrary]
push offset aPleaseCheckY_2
call dword ptr ds:[__imp_OutputDebugStringA]
pop esi
pop ebx
pop edi
mov eax, 0700h
pop ebp
pop ecx
ret
loc_745701:
push offset aDpnhpast_dll
call ebp
mov esi, eax
test esi, esi
jne short loc_745733
mov esi, dword ptr ds:[__imp_FreeLibrary]
push eax
call esi
push edi
call esi
push ebx
call esi
push offset aPleaseCheckY_3
call dword ptr ds:[__imp_OutputDebugStringA]
pop esi
pop ebx
pop edi
mov eax, 0800h
pop ebp
pop ecx
ret
loc_745733:
push offset aD3d9_dll_1
call ebp
push esi
mov esi, dword ptr ds:[__imp_FreeLibrary]
mov ebp, eax
call esi
push edi
call esi
push ebx
call esi
test ebp, ebp
jne short loc_745765
push offset aPleaseCheckY_4
call dword ptr ds:[__imp_OutputDebugStringA]
pop esi
pop ebx
pop edi
mov eax, 0801h
pop ebp
pop ecx
ret
loc_745765:
push ebp
call esi
pop esi
pop ebx
pop edi
mov eax, 0900h
pop ebp
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
