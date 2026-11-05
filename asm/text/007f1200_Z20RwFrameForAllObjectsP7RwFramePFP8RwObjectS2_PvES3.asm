.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
public loc_7f1220
public loc_7f1236
.text segment byte public use32 'CODE'
_Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
lea edi, [eax + 090h]
mov eax, dword ptr [eax + 090h]
cmp eax, edi
je short loc_7f1236
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_7f1220:
mov esi, dword ptr [eax]
add eax, -8
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_7f1236
cmp esi, edi
mov eax, esi
jne short loc_7f1220
loc_7f1236:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h
.text ends
end
