.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c925a4:byte
public _Z16RpWorldAddCameraP7RpWorldP8RwCamera
public loc_750f3e
.text segment byte public use32 'CODE'
_Z16RpWorldAddCameraP7RpWorldP8RwCamera:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c925a4]
push esi
lea esi, [ecx + eax*1]
mov eax, dword ptr [eax + 4]
test eax, eax
je short loc_750f3e
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_750f3e:
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 0Ch], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
