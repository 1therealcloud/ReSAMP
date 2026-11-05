.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GcurSelVM:byte
extern _Z24RwEngineGetVideoModeInfoP11RwVideoModei:near
public _isCurrentModeFullscreen
.text segment byte public use32 'CODE'
_isCurrentModeFullscreen:
mov eax, dword ptr ds:[GcurSelVM]
sub esp, 018h
push eax
lea ecx, [esp + 4]
push ecx
call near ptr _Z24RwEngineGetVideoModeInfoP11RwVideoModei
mov al, byte ptr [esp + 014h]
and al, 1
add esp, 020h
ret
db 090h,090h,090h
.text ends
end
