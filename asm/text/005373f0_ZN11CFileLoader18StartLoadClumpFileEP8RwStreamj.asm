.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv:near
extern _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv:near
extern _sub_72E570:near
public _ZN11CFileLoader18StartLoadClumpFileEP8RwStreamj
public loc_537427
public loc_53743d
public loc_537444
.text segment byte public use32 'CODE'
_ZN11CFileLoader18StartLoadClumpFileEP8RwStreamj:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
push ebx
push esi
call dword ptr [edx + 010h]
mov esi, dword ptr [esp + 0Ch]
push 0
push 0
cmp al, 6
push 010h
push esi
sete bl
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_537444
test bl, bl
je short loc_537427
call near ptr _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv
loc_537427:
push esi
call near ptr _sub_72E570
add esp, 4
test bl, bl
mov byte ptr [esp + 010h], al
je short loc_53743d
call near ptr _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv
loc_53743d:
mov al, byte ptr [esp + 010h]
pop esi
pop ebx
ret
loc_537444:
pop esi
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
