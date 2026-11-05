.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
public _Z13RpClumpRenderP7RpClump
public loc_749b34
public loc_749b54
public loc_749b5b
.text segment byte public use32 'CODE'
_Z13RpClumpRenderP7RpClump:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov esi, dword ptr [eax + 8]
lea ebp, [eax + 8]
cmp esi, ebp
mov ebx, eax
je short loc_749b5b
push edi
loc_749b34:
mov al, byte ptr [esi - 03Eh]
lea edi, [esi - 040h]
test al, 4
je short loc_749b54
mov eax, dword ptr [edi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
push edi
call dword ptr [edi + 048h]
add esp, 8
test eax, eax
jne short loc_749b54
xor ebx, ebx
loc_749b54:
mov esi, dword ptr [esi]
cmp esi, ebp
jne short loc_749b34
pop edi
loc_749b5b:
pop esi
mov eax, ebx
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
