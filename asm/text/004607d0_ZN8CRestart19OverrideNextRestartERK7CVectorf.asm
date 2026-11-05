.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CRestart15OverrideHeadingE:byte
extern _ZN8CRestart16OverridePositionE:byte
extern _ZN8CRestart16bOverrideRestartE:byte
extern unk_a4340c:byte
extern unk_a43410:byte
public _ZN8CRestart19OverrideNextRestartERK7CVectorf
.text segment byte public use32 'CODE'
_ZN8CRestart19OverrideNextRestartERK7CVectorf:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov dword ptr ds:[_ZN8CRestart16OverridePositionE], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[unk_a4340c], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_a43410], eax
mov dword ptr ds:[_ZN8CRestart15OverrideHeadingE], ecx
mov byte ptr ds:[_ZN8CRestart16bOverrideRestartE], 1
ret
db 090h
.text ends
end
