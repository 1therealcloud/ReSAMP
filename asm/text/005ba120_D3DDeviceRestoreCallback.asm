.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CMirrors11d3dRestoredE:byte
extern _savedD3DDeviceRestoreCallback:byte
extern g_realTimeShadowMan:byte
extern unk_c40351:byte
public _D3DDeviceRestoreCallback
public loc_5ba12b
public loc_5ba141
.text segment byte public use32 'CODE'
_D3DDeviceRestoreCallback:
mov eax, dword ptr ds:[_savedD3DDeviceRestoreCallback]
test eax, eax
je short loc_5ba12b
call eax
loc_5ba12b:
mov al, byte ptr ds:[g_realTimeShadowMan]
test al, al
je short loc_5ba141
mov al, 1
mov byte ptr ds:[unk_c40351], al
mov byte ptr ds:[_ZN8CMirrors11d3dRestoredE], al
ret
loc_5ba141:
mov byte ptr ds:[_ZN8CMirrors11d3dRestoredE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
