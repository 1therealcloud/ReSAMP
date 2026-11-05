.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z20RwRasterGetNumLevelsP8RwRaster
public loc_7fb171
public loc_7fb192
.text segment byte public use32 'CODE'
_Z20RwRasterGetNumLevelsP8RwRaster:
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx + 023h]
test al, al
js short loc_7fb171
mov eax, 1
ret
loc_7fb171:
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push ecx
lea ecx, [esp + 0Ch]
mov eax, dword ptr [eax + 0B8h]
push ecx
call eax
add esp, 0Ch
test eax, eax
je short loc_7fb192
mov eax, dword ptr [esp + 4]
ret
loc_7fb192:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
