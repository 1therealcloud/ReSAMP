.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwIm3DDestroyPlatformRenderPipelines:near
extern __rwIm3DDestroyPlatformTransformPipeline:near
extern unk_c9c078:byte
extern unk_c9c07c:byte
public __rwIm3DClose
.text segment byte public use32 'CODE'
__rwIm3DClose:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
lea edx, [ecx + eax*1 + 020h]
push edx
call near ptr __rwIm3DDestroyPlatformRenderPipelines
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
lea edx, [ecx + eax*1 + 01Ch]
push edx
call near ptr __rwIm3DDestroyPlatformTransformPipeline
mov eax, dword ptr ds:[unk_c9c07c]
add esp, 8
dec eax
mov dword ptr ds:[unk_c9c07c], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h
.text ends
end
