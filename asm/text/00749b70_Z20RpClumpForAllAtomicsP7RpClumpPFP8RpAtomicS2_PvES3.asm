.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
public loc_749b8a
public loc_749ba0
.text segment byte public use32 'CODE'
_Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
lea edi, [eax + 8]
mov eax, dword ptr [eax + 8]
cmp eax, edi
je short loc_749ba0
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_749b8a:
mov esi, dword ptr [eax]
add eax, -040h
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_749ba0
cmp esi, edi
mov eax, esi
jne short loc_749b8a
loc_749ba0:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
