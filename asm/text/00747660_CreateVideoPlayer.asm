.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CLSID_FilgraphManager:byte
extern IID_IGraphBuilder:byte
extern IID_IMediaControl:byte
extern IID_IMediaEventEx:byte
extern IID_IMediaSeeking:byte
extern IID_IVideoWindow:byte
extern __imp__CoCreateInstance@20:byte
extern __imp__CoInitialize@4:byte
extern __imp__MultiByteToWideChar@24:byte
extern __imp__SetFocus@4:byte
extern __imp__UpdateWindow@4:byte
extern _videoPlayerShow:near
extern mediaControl:byte
extern unk_c17054:byte
extern unk_c920d4:byte
extern unk_c920dc:byte
extern unk_c920e0:byte
extern unk_c920e4:byte
public _CreateVideoPlayer
public loc_7477b6
.text segment byte public use32 'CODE'
_CreateVideoPlayer:
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
sub esp, 0200h
push ecx
call dword ptr ds:[__imp__UpdateWindow@4]
mov eax, dword ptr [esp + 0208h]
push 0FFh
lea edx, [esp + 4]
push edx
push -1
push eax
push 0
push 0
call dword ptr ds:[__imp__MultiByteToWideChar@24]
push 0
call dword ptr ds:[__imp__CoInitialize@4]
test eax, eax
jl near ptr loc_7477b6
push offset unk_c920d4
push offset IID_IGraphBuilder
push 3
push 0
push offset CLSID_FilgraphManager
call dword ptr ds:[__imp__CoCreateInstance@20]
test eax, eax
jl near ptr loc_7477b6
mov eax, dword ptr ds:[unk_c920d4]
mov ecx, dword ptr [eax]
push 0
lea edx, [esp + 4]
push edx
push eax
call dword ptr [ecx + 034h]
test eax, eax
jl near ptr loc_7477b6
mov eax, dword ptr ds:[unk_c920d4]
mov ecx, dword ptr [eax]
push offset mediaControl
push offset IID_IMediaControl
push eax
call dword ptr [ecx]
test eax, eax
jl near ptr loc_7477b6
mov eax, dword ptr ds:[unk_c920d4]
mov edx, dword ptr [eax]
push offset unk_c920dc
push offset IID_IMediaEventEx
push eax
call dword ptr [edx]
test eax, eax
jl near ptr loc_7477b6
mov eax, dword ptr ds:[unk_c920d4]
mov ecx, dword ptr [eax]
push offset unk_c920e4
push offset IID_IMediaSeeking
push eax
call dword ptr [ecx]
test eax, eax
jl near ptr loc_7477b6
mov eax, dword ptr ds:[unk_c920d4]
mov edx, dword ptr [eax]
push offset unk_c920e0
push offset IID_IVideoWindow
push eax
call dword ptr [edx]
test eax, eax
jl short loc_7477b6
mov edx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [edx]
mov eax, dword ptr ds:[unk_c920e0]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 074h]
test eax, eax
jl short loc_7477b6
mov eax, dword ptr ds:[unk_c920e0]
mov ecx, dword ptr [eax]
push 046000000h
push eax
call dword ptr [ecx + 024h]
test eax, eax
jl short loc_7477b6
mov ecx, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [ecx]
mov eax, dword ptr ds:[unk_c920dc]
mov edx, dword ptr [eax]
push 0
push 040Dh
push ecx
push eax
call dword ptr [edx + 034h]
test eax, eax
jl short loc_7477b6
call near ptr _videoPlayerShow
mov eax, dword ptr ds:[mediaControl]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 01Ch]
test eax, eax
jl short loc_7477b6
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
push ecx
call dword ptr ds:[__imp__SetFocus@4]
loc_7477b6:
add esp, 0200h
ret
db 090h,090h,090h
.text ends
end
