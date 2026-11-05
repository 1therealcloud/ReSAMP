.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c925a8:byte
public _RpWorldAddAtomic
public loc_750fae
.text segment byte public use32 'CODE'
_RpWorldAddAtomic:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c925a8]
push esi
lea esi, [ecx + eax*1]
mov eax, dword ptr [eax + 4]
test eax, eax
je short loc_750fae
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_750fae:
mov eax, dword ptr [esp + 8]
mov dword ptr [esi], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
